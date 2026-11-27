# 実験室 · プロセスと監督

この実験では **Elixir の Supervisor が、Erlang の gen_server を一つ監督する**。初期値は0。足し算の依頼は1件ずつ処理され、値はその子プロセスのメモリにある。DB や Hex 依存は使わない。

## 起動する

ガイドのリポジトリを取得またはダウンロードし、ルートから次を実行する。テスト中に `reason: killed` に相当する監督ログが出るのは、停止させた子を観測しているため。最後は `1 passed` が目印になる。

```sh
cd src/examples/tally
mix test --trace
iex -S mix
```

Mix は `src/` の Erlang と `lib/` の Elixir を同じアプリにコンパイルする。起動元、状態の持ち主、検証をこの順に読むと短い。[Mix プロジェクト](examples/tally/mix.exs) · [監督ツリー](examples/tally/lib/application.ex) · [Erlang のサーバー](examples/tally/src/tally_server.erl) · [ExUnit テスト](examples/tally/test/tally_test.exs)

## PID と値を予測する

次を IEx に入力する。テストを実行した VM は既に終了しており、今の IEx は新しい VM から始まる。

```elixir
old = Process.whereis(:tally_server)
:tally_server.add(2)
:tally_server.add(5)
{old, :tally_server.value()}
Supervisor.which_children(Tally.Supervisor)
```

加算の返事は順に `2` と `7`。Elixir の `:tally_server.add(2)` は Erlang の `tally_server:add(2)` を呼ぶ。Erlang 側で返す `{reply, NewCount, NewCount}` の2要素目は呼び手への返事で、3要素目がサーバーの次の状態だ。[gen_server のコールバック仕様](https://www.erlang.org/doc/apps/stdlib/gen_server.html)

次は監視用の参照を作ってから、子だけを停止する。

```elixir
ref = Process.monitor(old)
Process.exit(old, :kill)
receive do
  {:DOWN, ^ref, :process, ^old, reason} -> reason
after
  2_000 -> :timeout
end
```

`:killed` が返れば、古い PID の終了を確認できた。監視通知の到着と新しい子の登録は別々のイベント。次の式で `nil` が見えたらもう一度評価し、新しい PID が現れてから値を読む。同梱テストはこの違いを待ち時間に上限を付けて扱う。

```elixir
Process.whereis(:tally_server)
Process.whereis(:tally_server) != old
:tally_server.value()
```

| 観察点 | 期待する結果 | コードで確かめる場所 |
| --- | --- | --- |
| 呼び出しに使う名前 | 再び `:tally_server` で呼べる | `start_link/0` の `{local, ?MODULE}` |
| 実体の PID | 再起動後は別の PID | `Supervisor.which_children/1` |
| 集計値 | 再起動後は0 | 新しい子の `init([]) -> {ok, 0}` |
| 障害を検知した側 | 監督プロセスは子を起動し直し、監視を登録した IEx は終了通知を受ける | 子の起動時のリンクと、IEx が作った monitor |

**次の問い**　利用者に「受け付けた加算は消えない」と約束するには、いつ応答すればよいか。保存と応答の間で子が落ちる例を描き、再送に同じイベント ID を使った場合まで考える。[OTP Design Principles](https://www.erlang.org/doc/system/design_principles.html)

## 配布しても起動するか

IEx を終了し、同じディレクトリで次を実行する（Unix 系）。Release は起動時にアプリの監督ツリーを立ち上げる。`rpc` は稼働中のノードで式を実行する。起動が完了するまで PID を確認してから RPC を呼ぶ。新規起動なら加算と読み取りはどちらも `3` を返す。

```sh
MIX_ENV=prod mix release
bin=_build/prod/rel/tally/bin/tally
"$bin" daemon
for attempt in 1 2 3 4 5; do
  "$bin" pid 2>/dev/null && break
  sleep 1
done
"$bin" rpc 'IO.inspect(:tally_server.add(3))'
"$bin" rpc 'IO.inspect(:tally_server.value())'
"$bin" stop
```

別のマシンへ配る段階では OS と CPU アーキテクチャ、リンクするシステムライブラリの条件も確かめる。[Mix Release の配布要件と起動コマンド](https://hexdocs.pm/mix/Mix.Tasks.Release.html)
