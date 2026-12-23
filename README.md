# LEAN JA

[Verso](https://github.com/leanprover/verso) でサイトを生成しています。

## ローカルでプレビューする

[elan](https://lean-lang.org/install/) をインストールし、次のコマンドを実行します。

```bash
lake exe site
lake exe verso-serve public
```

編集後は別のターミナルで `lake exe site` を再実行し、ブラウザを再読み込みしてください。
