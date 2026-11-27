# 16週間のロードマップ

プログラミング経験者が週4〜6時間を充てる想定。時間は提案なので、到達課題が解けた週は飛ばせる。初めて関数型言語に触れる人は第1〜2週を繰り返す。一本道の前半を終えてから、Web、データ処理、VM の好きな方向に比重を移す。

## 第1〜2週　値を変換する

IEx でリスト、タプル、マップ、バイナリを作る。次に1日分の `{サービス名, 待ち時間}` のリストからサービス別の件数を集計する。空、1件、同じキーが2件の例を ExUnit に書く。仕上げに文字列を1バイトずつ処理した例へ日本語を入れ、どの仮定が崩れるか説明する。Erlang でも1関数を書き、atom、binary、charlist の表現とパターンを見比べる。[Elixir 入門](https://hexdocs.pm/elixir/introduction.html) · [Erlang 入門](https://www.erlang.org/doc/system/getting_started.html) · [ExUnit](https://hexdocs.pm/ex_unit/ExUnit.html)

## 第3〜4週　待っているのは誰か

`spawn`、`send`、`receive` でカウンターを作る。返事に参照を付け、一度に二件投げても依頼元が結果を区別できるようにする。同じものを GenServer で書き、call の待ち時間とサーバーが処理を終える時刻を記録する。クライアント側が待つのをやめた後も依頼が実行され得ることを確かめる。**到達課題**は、同期呼び出しを再試行したときの二重加算を時系列で説明すること。[Elixir のプロセス](https://hexdocs.pm/elixir/processes.html) · [GenServer](https://hexdocs.pm/elixir/GenServer.html)

## 第5〜6週　障害と状態を別々に扱う

[同梱の実験](lab.md)で監督ツリーを起動し、子の PID とカウンター値を再起動前後で比べる。次に独立した子をもう一つ加え、`:one_for_one` と `:one_for_all` で巻き込まれる範囲を予測する。**到達課題**は、ある子だけが壊れた場合と、何度も壊れて監督プロセスが諦める場合の二つの図を描くこと。[Supervisor](https://hexdocs.pm/elixir/Supervisor.html) · [OTP Design Principles](https://www.erlang.org/doc/system/design_principles.html)

## 第7〜8週　Erlang 側から同じシステムを作る

Rebar3 で OTP アプリを作り、カウンターの `gen_server` と監督ツリーを Erlang だけで実装する。EUnit で公開 API を検証し、既存の Elixir 実習と同じ入力を与える。接続中・準備完了・停止中のように、許されるイベントが状態によって変わる題材を一つ `gen_statem` に移す。**到達課題**は、状態・イベント・次状態の表とテストが対応していること。[Rebar3](https://rebar3.org/docs/getting-started/) · [EUnit](https://www.erlang.org/doc/apps/eunit/chapter.html) · [gen_statem](https://www.erlang.org/doc/apps/stdlib/gen_statem.html)

## 第9〜10週　遅い消費者に合わせる

同じログを順次処理し、次に `Task.async_stream/3` で同時数を1、2、4に変える。結果の一致、処理時間、実行中タスク数を記録する。継続的に届くデータには GenStage で消費者が件数を要求する構成を試す。Flow はキー別の並列集計、Broadway はバッチや処理済みメッセージの確認を学ぶ週に読む。**到達課題**は、並列数を増やして速くなった工程と、下流の待ちが増えた工程を見分けること。[Task](https://hexdocs.pm/elixir/Task.html) · [GenStage](https://hexdocs.pm/gen_stage/GenStage.html) · [Broadway](https://hexdocs.pm/broadway/Broadway.html)

## 第11〜12週　永続化と利用者への応答

集計を保存する小さなサービスを作る。Web を主戦場にする人は Phoenix と Ecto でイベントを1件登録し、LiveView に反映する。バッチが中心なら Oban のジョブで同じ保存処理を呼ぶ。どちらも入力に一意なイベント ID を持たせ、同じ依頼を二度送る。**到達課題**は、アプリの再起動と重複配送の両方を経ても集計値が変わらないテストを書くこと。[Phoenix](https://hexdocs.pm/phoenix/up_and_running.html) · [Ecto](https://hexdocs.pm/ecto/getting-started.html) · [Oban](https://hexdocs.pm/oban/Oban.html)

## 第13〜14週　運用の問いを測定に変える

`mix release` で作った配布物を別の作業ディレクトリから起動し、意図的に遅くした消費者の待ち行列を測る。2ノードの演習では片方を止め、呼び出し元の見え方と、もう片方に残るデータを記録する。**到達課題**は、[運用の演習](runtime.md)からグラフまたは表を一つ作り、取得条件と対策前後の数値を添えること。[Mix Release](https://hexdocs.pm/mix/Mix.Tasks.Release.html) · [Distributed Erlang](https://www.erlang.org/doc/system/distributed.html)

## 第15〜16週　実装から仮説を確かめる

興味に合わせて[コード読解](reading.md)から一つ選ぶ。再起動なら NimblePool、ノートブックなら Kino と Livebook、言語処理なら[型推論の設計](versions.md)が入口になる。「誰が状態を所有するか」「どの入力が失敗するか」を予測し、公開 API、コールバック、テストをそれぞれ一か所示す。マクロを使うライブラリを選んだら `quote` と `Macro.to_string/1` で小さな式の生成結果を見る。[Macro](https://hexdocs.pm/elixir/Macro.html) · [Protocol](https://hexdocs.pm/elixir/Protocol.html)

**修了制作**は一つのリポジトリに、再現できる起動手順、正常・障害・再試行のテスト、計測表、設計上の選択理由を残すこと。別の人が監督ツリーを眺めてから同じ障害を再現し、どのデータが戻るかを予測できれば仕上がり。
