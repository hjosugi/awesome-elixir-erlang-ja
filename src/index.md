# Elixir / Erlang 実践ガイド

小さなカウンターに `7` を保存する。担当プロセスを止める。次に読むと `0` が返る。このとき、何が復旧して、値はどこで失われたのか。このガイドでは、Elixir で監督プロセスを書き、Erlang でその子を実装して、答えを手元で確かめる。

Elixir と Erlang は BEAM という実行環境を共有する。OTP は、その上でサーバー、監督ツリー、アプリケーションを組み立てるためのライブラリと設計原則を提供する。同じ例を二つの言語で追えば、構文の違いと実行時の仕組みを一度に学べる。[Elixir 公式入門](https://hexdocs.pm/elixir/introduction.html) · [OTP Design Principles](https://www.erlang.org/doc/system/design_principles.html)

| 今やりたいこと | 読み始める場所 |
| --- | --- |
| 初めて IEx と Erlang シェルを触る | [最初の30分](start.md) |
| アプリやノートを手元ですぐ動かす | [Nix と Go Task の実行サンプル](samples.md) |
| 一人で数か月かけて学ぶ | [16週間のロードマップ](roadmap.md) |
| すでに関数は書ける。並行処理を実感したい | [実験室で再起動を観察する](lab.md) |
| 普段は Phoenix を使っていて、遅延やメモリの原因を追いたい | [本番運用と BEAM 内部](runtime.md) |
| ライブラリを一つ読み切りたい | [NimblePool の失敗時のテストから入る](reading.md) |
| 教材や勉強会を探したい | [Awesome リスト](awesome.md) · [日本のコミュニティ](community.md) |

**調査基準日**　2026年11月28日（日本時間）。安定版、開発ビルド、依存ライブラリの公開日と出典は[バージョン表](versions.md)にまとめた。学習期間と課題の順番はこのガイドの提案。週数を過ぎても実験結果を自分の言葉で説明できれば、次へ進んでよい。
