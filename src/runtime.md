# 本番運用と BEAM 内部

遅いリクエストを一つ見つけたら、実行に時間を使ったのか、処理を始めるまで待ったのかを調べる。ここでは、小さなローカル実験から、その違いを本番で観測する手掛かりまでをつなぐ。

## メールボックスの増加を測る

IEx で、合図を待つプロセスへ仕事を10個送る。最初の `receive` は `:go` だけを取り出すので、合図の前は仕事がキューに残る。この例では同じ送り手が全メッセージを送る。

```elixir
worker = spawn(fn ->
  receive do
    :go -> Enum.each(1..10, fn _ -> receive do :item -> :ok end end)
  end
end)
ref = Process.monitor(worker)
Enum.each(1..10, fn _ -> send(worker, :item) end)
Process.info(worker, :message_queue_len)
send(worker, :go)
receive do
  {:DOWN, ^ref, :process, ^worker, reason} -> reason
after
  2_000 -> :timeout
end
```

合図の前は `{:message_queue_len, 10}`、消費後の終了理由は `:normal`。キュー長は件数で、処理時間やメモリのバイト数は別に測る。実アプリでは受信時刻、処理開始時刻、完了時刻を記録して、待ち時間と処理時間に分ける。Phoenix ならルーティング、DB クエリ、チャネルなどの Telemetry イベントが観測点になる。[Process](https://hexdocs.pm/elixir/Process.html) · [Phoenix Telemetry](https://hexdocs.pm/phoenix/telemetry.html)

## 症状から読む BEAM の資料

| 実験で見えた症状 | 次に観察するもの | 記録する条件 |
| --- | --- | --- |
| 一つのサーバーだけ依頼が滞る | PID ごとのキュー長、処理時間、下流への同時数。GenStage の demand を変えてどこで生産を待たせるか調べる。[GenStage](https://hexdocs.pm/gen_stage/GenStage.html) | 入力件数、送信間隔、消費者数 |
| CPU を使い切る | プロファイラで呼び出し回数と時間を絞る。reductions は VM の仕事量の目安で、経過時間と分ける。[OTP Profiling](https://www.erlang.org/doc/system/profiling.html) | OTP・CPU・ウォームアップ、逐次版の結果 |
| 大きな入力を処理した後にメモリが残る | プロセスのヒープと参照共有されるバイナリを区別する。小さな部分バイナリの保持で元データの寿命が延びる例を調べる。[バイナリの扱い](https://www.erlang.org/doc/system/binaryhandling.html) · [ERTS の GC](https://www.erlang.org/doc/apps/erts/garbagecollection.html) | 入力の大きさ、何を保持したか、測定時刻 |
| キャッシュを持つ子が落ちると表が消える | ETS テーブルの owner と heir を確認する。プロセス再起動、表の所有権移譲、ノード終了を別々に試す。[ETS](https://www.erlang.org/doc/apps/stdlib/ets.html) | 表を作った PID、アクセス権、終了の順 |
| ノード間の呼び出しが途中で切れる | 切断通知を受けた側から、相手が処理を完了したか判定できるかを考える。依頼 ID と結果の記録を突き合わせる。[Distributed Erlang](https://www.erlang.org/doc/system/distributed.html) | 送信・処理・応答のどこで接続が切れたか |

GUI のある開発環境なら Observer で監督ツリーを開き、カウンターの PID、メモリ、メッセージ列を IEx の観察と比べる。VM 内部へ進むときは、プロセスごとのメモリ管理、スケジューラがプロセスを交代する契機、BEAM 命令をネイティブコードに変換する BeamAsm の順で読む。[Observer](https://www.erlang.org/doc/apps/observer/observer.html) · [プロセスのコスト](https://www.erlang.org/doc/system/eff_guide_processes.html) · [BeamAsm](https://www.erlang.org/doc/apps/erts/beamasm.html)

## 得意分野を一つ深くする

- **Web**　LiveView の接続し直しを発生させ、assigns と DB のどちらが画面を復元するか調べる。Ecto では入力検証と DB の一意制約を組み合わせ、同時に同じ ID を送るテストを書く。[LiveView](https://hexdocs.pm/phoenix_live_view/Phoenix.LiveView.html) · [Ecto.Changeset](https://hexdocs.pm/ecto/Ecto.Changeset.html)
- **データ処理**　同じ入力のキー別集計を Enum と Flow で比較する。Broadway でバッチ処理と確認応答を分けて追う。数値計算をしたい場合は Nx のテンソルで形状・要素型・計算結果を記録する。[Flow](https://hexdocs.pm/flow/Flow.html) · [Broadway](https://hexdocs.pm/broadway/Broadway.html) · [Nx](https://hexdocs.pm/nx/Nx.html)
- **インターフェースと VM**　Pythonx の同一 OS プロセス内呼び出し、ElixirKit の子プロセスとの通信を比べる。各方式でデータが境界を何回越え、相手の終了を誰が観測するかを書き出す。[対応する実装とテスト](reading.md)
