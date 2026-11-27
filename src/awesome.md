# Awesome Elixir / Erlang

**日本語で選べる BEAM の資料集。** 各項目に「何を確かめたいときに開くか」を付けた。最初の三つだけなら、Elixir 入門で関数を書き、OTP Design Principles で監督の目的を読み、[同梱カウンター](lab.md)で結び付けよう。

## 言語・ツールチェーン

- **Elixir Getting Started** — パターンマッチ、バイナリ、プロトコルを IEx で試す。既存コードに出てきた構文の名前を調べるときにも使える。[公式チュートリアル](https://hexdocs.pm/elixir/introduction.html)
- **Erlang Getting Started** — Erlang シェル、逐次プログラム、メッセージ送受信に入る。特に関数の節と `receive` を同じ入力で Elixir と書き比べる。[公式チュートリアル](https://www.erlang.org/doc/system/getting_started.html)
- **Mix / Rebar3** — 両言語でアプリを作成し、テストを走らせ、どのディレクトリがコンパイル対象かを比べる。[Mix の導入](https://hexdocs.pm/elixir/introduction-to-mix.html) · [Rebar3 の導入](https://rebar3.org/docs/getting-started/)
- **Elixir School** — 日本語で言語機能を引きたいときの補助教材。標準ライブラリの細部は使っている版の公式ドキュメントに戻って確かめる。[日本語版](https://elixirschool.com/ja)
- **Exercism** — 同じ小問題を2言語で解き、戻り値と失敗例を比較する。小さい関数の反復練習に。[Elixir トラック](https://exercism.org/tracks/elixir) · [Erlang トラック](https://exercism.org/tracks/erlang)
- **Expert** — エディタから定義へ移動して、ライブラリの呼び出しを実装まで追う。導入先のエディタ別手順もある。[公式サイト](https://expert-lsp.org/)

## OTP・分散・テスト

- **OTP Design Principles** — どのプロセスがどの子を起動し、どこまで再起動するかを決めるときの基本文献。[設計原則](https://www.erlang.org/doc/system/design_principles.html)
- **GenServer / gen_server** — `call` の送信者とコールバックの実行先を区別し、同じ要求への返事を両言語で追う。[Elixir](https://hexdocs.pm/elixir/GenServer.html) · [Erlang](https://www.erlang.org/doc/apps/stdlib/gen_server.html)
- **gen_statem** — 再接続するクライアントのように、同じイベントの意味が状態で変わるプログラムを書く。[公式リファレンス](https://www.erlang.org/doc/apps/stdlib/gen_statem.html)
- **ETS / Mnesia** — 一ノードの共有テーブルの所有権を調べるなら ETS。トランザクション、複製、ディスク上のテーブルも扱うなら Mnesia の設計条件を読む。[ETS](https://www.erlang.org/doc/apps/stdlib/ets.html) · [Mnesia](https://www.erlang.org/doc/apps/mnesia/mnesia_chap1.html)
- **peer** — テストから別の Erlang ノードを起動・停止し、ノード切断とワーカープロセスの終了を別々に観察する。[peer](https://www.erlang.org/doc/apps/stdlib/peer.html)
- **ExUnit / EUnit / Common Test** — 小さな関数の assertion は ExUnit や EUnit、複数の構成や初期化・後処理を伴う Erlang のスイートは Common Test が読解の入口。[ExUnit](https://hexdocs.pm/ex_unit/ExUnit.html) · [EUnit](https://www.erlang.org/doc/apps/eunit/chapter.html) · [Common Test](https://www.erlang.org/doc/apps/common_test/basics_chapter.html)
- **StreamData / PropEr** — 「どの整数列でも集計の総和が保たれる」のような性質を書き、失敗する入力を小さくする過程を観察する。[StreamData](https://hexdocs.pm/stream_data/StreamData.html) · [PropEr](https://proper-testing.github.io/)
- **Mox** — テストが作った期待値を、どのプロセスから使えるかを調べる。behaviour の契約を学ぶ題材にもなる。[Mox](https://hexdocs.pm/mox/Mox.html)

## Web・永続化・ネットワーク

- **Phoenix / LiveView** — ブラウザからボタンを押し、イベントが届くプロセスと再描画される箇所を追う。[Phoenix 導入](https://hexdocs.pm/phoenix/up_and_running.html) · [LiveView](https://hexdocs.pm/phoenix_live_view/Phoenix.LiveView.html)
- **Ecto** — 未入力の値を changeset に渡し、アプリ側の検証とデータベース側の制約が働く時点を確かめる。[Getting Started](https://hexdocs.pm/ecto/getting-started.html) · [Changeset](https://hexdocs.pm/ecto/Ecto.Changeset.html)
- **Oban** — キュー、ジョブの状態と再試行を追う。一度失敗させても二重に保存しない設計の演習に。[Oban.Worker](https://hexdocs.pm/oban/Oban.Worker.html)
- **Ash** — 一つのリソースに読み取りと更新のアクションを定義し、公開する操作を宣言で表す。[Get Started](https://hexdocs.pm/ash/get-started.html)
- **Cowboy / Ranch** — Erlang 側の HTTP サーバーとソケットを受け付ける層の境界を調べる。[Cowboy](https://github.com/ninenines/cowboy) · [Ranch](https://github.com/ninenines/ranch)

## 並行データ処理・ノートブック

- **GenStage / Flow / Broadway** — demand の伝播、キーごとの集計、確認応答のどれを学びたいかで選ぶ。[GenStage](https://hexdocs.pm/gen_stage/GenStage.html) · [Flow](https://hexdocs.pm/flow/Flow.html) · [Broadway](https://hexdocs.pm/broadway/Broadway.html)
- **Livebook / Kino** — 実験の予想、式、結果を一枚のノートに残す。表示を部分更新するときは Kino.Frame が入口。[Livebook](https://livebook.dev/) · [Kino](https://hexdocs.pm/kino/Kino.html)
- **Nx / Explorer** — テンソルの形状と軸を追うなら Nx、列の絞り込みや表形式の集計には Explorer。同じデータに対する表現の違いを比べられる。[Nx](https://hexdocs.pm/nx/Nx.html) · [Explorer.DataFrame](https://hexdocs.pm/explorer/Explorer.DataFrame.html)
- **Nerves** — 組み込み機器のファームウェアに OTP アプリを載せる。対応ボードと開発ホストを選ぶところから始める。[公式 Getting Started](https://hexdocs.pm/nerves/getting-started.html)

## 運用・VM・型

- **Telemetry / LiveDashboard** — アプリが発行するイベント、測定値、メタデータを調べる。Phoenix のダッシュボードで表示に結び付ける。[Telemetry](https://hexdocs.pm/telemetry/telemetry.html) · [LiveDashboard](https://github.com/phoenixframework/phoenix_live_dashboard)
- **Observer / recon** — 手元で監督ツリーをたどるなら Observer。どのプロセスやポートが資源を消費しているかを絞る関数群は recon で読める。[Observer](https://www.erlang.org/doc/apps/observer/observer.html) · [recon](https://github.com/ferd/recon)
- **The BEAM Book / ERTS** — 命令やスケジューラの背景を本で読み、ガベージコレクタや JIT の現在の実装を OTP の文書で確かめる。[著者の案内](https://happihacking.com/resources/the-beam-book/) · [GC](https://www.erlang.org/doc/apps/erts/garbagecollection.html) · [BeamAsm](https://www.erlang.org/doc/apps/erts/beamasm.html)
- **Elixir の型 / Dialyzer** — コンパイラがガードから得る情報と、Erlang の success typing が検出する不整合をそれぞれ読む。[Elixir の型入門](https://hexdocs.pm/elixir/gradual-set-theoretic-types.html) · [Dialyzer](https://www.erlang.org/doc/apps/dialyzer/dialyzer.html)
- **Gleam** — 同じ BEAM 上で静的型付き言語の分岐とエラー処理を試す。結果型から一つパターンを除いて診断を読む。[公式ツアー](https://tour.gleam.run/)

## さらに探す

書籍には[版と読む章を付けた読書ガイド](books.md)、OSS には[実ファイルから追える読解ガイド](reading.md)、日本のイベントには[主催者と過去資料の一覧](community.md)がある。別のライブラリを探すときは、既存の Awesome リストから候補を拾い、Hex の配布版とリポジトリの README・テストを確認する。[Awesome Elixir](https://github.com/h4cc/awesome-elixir) · [Awesome Erlang](https://github.com/drobakowski/awesome-erlang) · [Hex](https://hex.pm/)
