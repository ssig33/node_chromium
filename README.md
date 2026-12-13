# node_chromium

Node.js と Chromium、日本語フォントを入れた Docker イメージ。

## 中身

- ベース: `node:26-trixie` (Node.js 26、Debian trixie)
- apt で入れるもの: `chromium`、`chromium-driver`、`fonts-vlgothic`

## 公開先

`ghcr.io/ssig33/node_chromium`

```sh
docker pull ghcr.io/ssig33/node_chromium:main
```

対応プラットフォームは `linux/amd64` と `linux/arm64`。

## タグ

タグは `docker/metadata-action` の既定の規則で付く。

| きっかけ | タグ |
| --- | --- |
| `main` への push | `main` |
| 毎月 1 日 02:00 (UTC) の定期ビルド | `nightly` と `main` |
| Actions の画面からの手動実行 (`workflow_dispatch`) | 実行したブランチの名前 (`main` で実行すれば `main`) |
| リリースの公開 | リリースのタグ名 |

Pull Request ではビルドだけを行い、イメージは push しない。

どのきっかけでも、push の前に amd64 のイメージで `node`、`chromium`、`chromedriver` が動くことを確かめる。
