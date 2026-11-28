# Elixir / Erlang 実践ガイド

日本語の学習ロードマップ、ソースコード読解、Awesome リストを収めた mdBook。2026年11月28日時点の資料をもとに、同じ BEAM の上で Elixir と Erlang を行き来しながら学べます。

- [実行サンプル7本](src/samples.md)を ZIP で取得し、Nix と Go Task で起動する。
- [最初の30分](src/start.md)で UTF-8 のバイナリとプロセス間通信を試す。
- [16週間のロードマップ](src/roadmap.md)から、自分の到達課題を選ぶ。
- [監督ツリーの実験](src/lab.md)で Elixir の Supervisor と Erlang の gen_server を一緒に動かす。
- [3組織の OSS 読解](src/reading.md)で Dashbit、Livebook、Tidewave の実装とテストを読む。
- [バージョン表](src/versions.md)、[教材](src/books.md)、[国内コミュニティ](src/community.md)、[Awesome リスト](src/awesome.md)から一次資料を探す。

## ローカルで読む

Markdown は [src の目次](src/SUMMARY.md) から直接読めます。ウェブ版は mdBook 0.5.2 でビルドできます。トップページは生成された `book/index.html` です。[mdBook の配布ページ](https://github.com/rust-lang/mdBook/releases/tag/v0.5.2)

```sh
mdbook build
mdbook serve --open
```

## 実習を動かす

Elixir 1.20.5 と Erlang/OTP 29.1.3 で動作確認したサンプルです。外部パッケージや DB は不要です。

```sh
cd src/examples/tally
mix test --trace
iex -S mix
```

## GitHub Pages で公開する

公開先は `hjosugi/awesome-elixir-erlang-ja` です。標準の Pages URL は `https://hjosugi.github.io/awesome-elixir-erlang-ja/` です。

Markdown と設定を置くブランチは `public` です。公開先リポジトリの **Settings → Pages → Build and deployment → Source** で **GitHub Actions** を選びます。`public` への push で mdBook をビルドし、生成した `book/` をデプロイします。先に push 済みなら **Actions → Publish learning guide → Run workflow** で `public` を選んで実行できます。公開 URL は成功した deploy ジョブの Environment に表示されます。[ワークフロー](.github/workflows/pages.yml) · [GitHub Pages の公開元設定](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site)
