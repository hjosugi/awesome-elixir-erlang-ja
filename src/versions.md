# バージョンと型システム

新しく始めるなら、**Elixir 1.20.5 と Erlang/OTP 29.1.3** を組み合わせる。Elixir の互換表では 1.20 系が OTP 27・28・29 に対応している。既存プロジェクトを読むときは、先にプロジェクトの指定と `mix.lock` を確かめる。調査日は **2026年11月28日（日本時間）**。以下の公開日は配布元に記載された日付に従う。[Elixir の互換表](https://hexdocs.pm/elixir/compatibility-and-deprecations.html)・[Erlang/OTP のダウンロード](https://www.erlang.org/downloads)

## 言語と実行環境

| 対象 | 確認した版と公開日 | 読み方と根拠 |
| --- | --- | --- |
| Elixir | **1.20.5**（2026-10-29 UTC） | 1.20.0 は6月3日公開。型警告の例は 1.20.0 の発表にまとまっている。[1.20.5 リリース](https://github.com/elixir-lang/elixir/releases/tag/v1.20.5)・[1.20.0 発表](https://elixir-lang.org/blog/2026/06/03/elixir-v1-20-0-released/) |
| Elixir 1.21 の開発版 | **v1.21-latest**（2026-11-27 UTC に自動リリース作成） | 調査時点の `v1.21` で始まる公開タグはこの自動ビルドだけだった。同じコミットの `VERSION` は `1.21.0-dev`。番号付きの正式版・RC のタグは掲載されていない。[確認した VERSION](https://github.com/elixir-lang/elixir/blob/096bc20d7cc4999b767acc042d1ea036240c773c/VERSION)・[自動ビルド](https://github.com/elixir-lang/elixir/releases/tag/v1.21-latest)・[1.21 の公開タグ](https://api.github.com/repos/elixir-lang/elixir/git/matching-refs/tags/v1.21) |
| Erlang/OTP | **29.1.3**（2026-11-24） | OTP は複数のメジャー系列に同日パッチが出ることがある。現行系列は公式 Downloads と個別パッチの両方で確認する。[Downloads](https://www.erlang.org/downloads)・[29.1.3 の変更点](https://www.erlang.org/patches/OTP-29.1.3) |

OTP 29 のリリースノートでは、従来のタプルを使う record と、ランタイムが型として扱う native record を見比べたい。後者は OTP 29 では実験的機能。ガード `is_integer/3` が整数の範囲を判定する例、内包表記に関する EEP 77・78、新しいコンパイラ警告にも短い実例がある。[OTP 29 Highlights](https://www.erlang.org/blog/highlights-otp-29/)

手元の端末では `elixir --version` で Elixir と実行中の OTP 系列を確認できる。IEx では `System.version()` が Elixir、`:erlang.system_info(:otp_release)` が OTP のメジャー系列を返す。後者の `~c"29"` からパッチ番号までは判別できない。[インストール手順](https://elixir-lang.org/install/)・[system_info のリファレンス](https://www.erlang.org/doc/apps/erts/erlang.html#system_info/1)

## 型を学ぶ三つの段階

1. **今使える型推論を読む。** Elixir 1.20 では、関数の節、パターン、ガード、本体の式から型を推論し、注釈のない既存プログラムもコンパイル時に漸進的に検査する。たとえば関数に `when is_integer(n)` があり、その関数を文字列リテラルで呼ぶと、どの式同士が両立しないのかを診断から追える。実行時まで値が定まらない箇所には `dynamic()` が残る。[型入門](https://hexdocs.pm/elixir/gradual-set-theoretic-types.html)・[1.20 の具体例](https://elixir-lang.org/blog/2026/06/03/elixir-v1-20-0-released/)
2. **次の課題は型付き struct。** 目標は、フィールドの型が、その struct をパターンマッチする別の場所にも伝わること。手元で試すときは、現行の `defstruct` に推論が効く例と、開発計画で紹介される構文を区別する。[開発計画の第2段階](https://elixir-lang.org/blog/2026/01/09/type-inference-of-all-and-next-15/)
3. **その先に型シグネチャがある。** 関数の入力と出力の関係、パラメトリック多相、プロトコル多相を表す段階。公式発表では、性能と研究課題を評価してから進む方針で、完了日は未定。理論に踏み込むなら、先に論文で union・intersection・negation の意味を押さえ、次にコンパイラが式から入力の型を絞る手法を読む。[設計論文](https://arxiv.org/abs/2306.06391)・[11月の型推論の解説](https://elixir-lang.org/blog/2026/11/10/inference-narrowing-reverse-arrows/)・[開発状況](https://elixir-lang.org/blog/2026/06/03/elixir-v1-20-0-released/)

**既存コードの `@spec` は読み続ける。** Erlang 由来の typespec は ExDoc の API ドキュメントと Dialyzer の解析に使われる。Dialyzer は「正常に戻る呼び出しで取り得る型」を推定する success typing に基づく。既存プロジェクトで `@spec` と警告を対応させる練習は Erlang 側の読解にもつながる。Elixir 1.20.5 の公式リファレンスは将来の段階的な移行の可能性に触れている。撤去日や移行先のパッケージはそこでは指定されていない。[Elixir の Typespecs](https://hexdocs.pm/elixir/typespecs.html)・[Erlang の Dialyzer](https://www.erlang.org/doc/apps/dialyzer/dialyzer.html)

## 周辺プロジェクトで最初に試すこと

Web・ジョブ・データ処理から、今作りたいものに合う行を選ぶ。Hex に配布されているライブラリは公開履歴、言語やエディタツールは開発元のリリースを確認した。

| プロジェクト | 安定版 | 公開日 | 最初の実験と資料 |
| --- | --- | --- | --- |
| Phoenix | 1.8.17 | 2026-11-20 | 生成したアプリにルートを一つ足し、HTTP リクエストがどのモジュールへ届くか追う。[Up and Running](https://hexdocs.pm/phoenix/up_and_running.html)・[公開履歴](https://hex.pm/packages/phoenix/versions) |
| Phoenix LiveView | 1.2.15 | 2026-11-21 | カウンターを作り、初回の描画と接続後の `mount/3`、クリック後の `handle_event/3` を観察する。[LiveView](https://hexdocs.pm/phoenix_live_view/Phoenix.LiveView.html)・[公開履歴](https://hex.pm/packages/phoenix_live_view/versions) |
| Ecto | 3.14.3 | 2026-11-04 | 無効な入力を changeset で検証し、DB に問い合わせを送る箇所を探す。[Getting Started](https://hexdocs.pm/ecto/getting-started.html)・[公開履歴](https://hex.pm/packages/ecto/versions) |
| Ash | 3.38.1 | 2026-11-24 | リソースを一つ定義し、作成と読み取りのアクションを公開する。[Get Started](https://hexdocs.pm/ash/get-started.html)・[リリース](https://github.com/ash-project/ash/releases/tag/v3.38.1) |
| Oban | 2.24.2 | 2026-10-14 | 保存したジョブを一度失敗させ、再試行時にも副作用が重複しない処理を書く。[Oban.Worker](https://hexdocs.pm/oban/Oban.Worker.html)・[公開履歴](https://hex.pm/packages/oban/versions) |
| GenStage | 1.3.2 | 2025-07-15 | consumer の要求件数（demand）を変え、producer が生成するタイミングを記録する。[GenStage](https://hexdocs.pm/gen_stage/GenStage.html)・[公開履歴](https://hex.pm/packages/gen_stage/versions) |
| Broadway | 1.3.1 | 2026-11-04 | 受信、処理、確認応答の境界を追い、成功したメッセージと失敗したメッセージがどこへ渡るか調べる。[Broadway](https://hexdocs.pm/broadway/Broadway.html)・[Hex 配布版](https://hex.pm/packages/broadway/1.3.1) |
| Nx | 1.1.0 | 2026-11-27 UTC（日本時間28日） | 2次元テンソルを作り、軸を変えて和を取る。式を書き換える前に形状と型を予測する。[Nx](https://hexdocs.pm/nx/Nx.html)・[1.1.0 の配布記録](https://hex.pm/packages/nx/1.1.0)・[公式変更点](https://github.com/elixir-nx/nx/releases/tag/v1.1.0) |
| Livebook | 0.19.11 | 2026-11-25 | 空のノートを作り、前のセルで定義した値を使うセルを追加。再評価後の結果と説明を一緒に保存する。[Livebook](https://livebook.dev/)・[リリース](https://github.com/livebook-dev/livebook/releases/tag/v0.19.11) |
| Expert | 0.2.4 | 2026-11-17 UTC | Elixir 用の言語サーバー。自分のエディタで設定し、定義への移動とコンパイル診断の両方を試す。[Expert](https://expert-lsp.org/)・[リリース](https://github.com/expert-lsp/expert/releases/tag/v0.2.4) |
| Gleam | 1.19.2 | 2026-10-12 UTC | BEAM を共有する静的型付き言語。`Result` の成功・失敗をパターンマッチし、分岐を一つ消したときのコンパイラの反応を Elixir と比較する。[言語ツアー](https://tour.gleam.run/)・[リリース](https://github.com/gleam-lang/gleam/releases/tag/v1.19.2) |

## ソース読解用ライブラリの版

NimblePool は11月16日に Hex へ 1.2.0 が配布された。GitHub のタグ表示と配布版が異なるため、以下は Hex の配布記録、読解章はテストを確認したコミットを参照する。[配布メタデータ](https://hex.pm/api/packages/nimble_pool/releases/1.2.0)・[GitHub タグ](https://github.com/dashbitco/nimble_pool/tags)

読解会で同じコードを開くときに使える版を挙げる。実際に追うファイルと問いは[ソース読解ガイド](reading.md)にまとめた。

| 組織 | 確認した公開版 |
| --- | --- |
| Dashbit | [NimbleOptions 1.2.0](https://github.com/dashbitco/nimble_options/tree/v1.2.0)、[NimblePool 1.2.0](https://hex.pm/packages/nimble_pool/1.2.0)、[Mox 1.3.2](https://hex.pm/packages/mox/1.3.2)、[Flow 1.2.4](https://hex.pm/packages/flow/1.2.4)。Mint.OTLP は公開タグを確認できなかったため[調査したコミット](https://github.com/dashbitco/mint_otlp/tree/1e96fb33500573a4d0805f8fd7bc854830c6dad2)を参照。 |
| Livebook | [Kino 0.19.1](https://hex.pm/packages/kino/0.19.1)、[Pythonx 0.4.11](https://hex.pm/packages/pythonx/0.4.11)、[ElixirKit 0.1.0](https://hex.pm/packages/elixirkit/0.1.0) |
| Tidewave | Phoenix 向けのリポジトリ名は `tidewave_phoenix`、Hex 上の名前は [tidewave 0.9.2](https://hex.pm/packages/tidewave/0.9.2)。 |
