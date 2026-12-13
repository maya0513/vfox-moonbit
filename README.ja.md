# vfox-moonbit

[English](README.md) | 日本語

[MoonBit](https://www.moonbitlang.com/) toolchainをmise(traditional vfox backend)から利用するためのプラグインです。

## インストール

<!-- BEGIN GENERATED VERSIONS: maintained by scripts/update_latest.ts; do not edit -->
MoonBit 1.0.0のプレリリース、`1.0.0-rc2+ca74ebe6d`を利用できます。完全なバージョン番号を指定してインストールします。

```shell
mise install 'vfox:maya0513/vfox-moonbit@1.0.0-rc2+ca74ebe6d'
```

最新の安定版は`0.10.22+124d61d05`で、`latest`でインストールできます。
<!-- END GENERATED VERSIONS -->

```shell
mise use 'vfox:maya0513/vfox-moonbit@latest'
moon version
```

または、projectの`mise.toml`に宣言して、そこからインストールします。

```toml
[tools]
"vfox:maya0513/vfox-moonbit" = "latest"
```

```shell
mise install
moon version
```

登録済みのバージョンはいずれも完全なバージョン番号でインストールできるため、`latest`の代わりに特定のreleaseを`mise.toml`へ固定することもできます。

CIでは最新の安定版miseを使用します。

## 対応host

- Linux x86_64 (glibc)
- Linux arm64 (glibc)
- macOS arm64 (Apple Silicon)
- Windows x86_64

macOS Intel、Windows ARM64、32-bit、musl/Alpineは対応していません。NixOSは`nix-ld`などで公式のglibc-linked ELFを実行できる場合に限り、best-effortで動作します。

## ネイティブビルド

`native`ターゲットは単独では機械語を生成しません。`moon`がMoonBitのコードをCに変換し、hostにインストールされたCツールチェーンでリンクします。native targetが必要とするplatform固有のtoolやlibraryは管理対象外です。ネイティブビルドが動くよう、完全なシステムCツールチェーンを用意してください。

- Cコンパイラ（`cc`）とアーカイバ（`ar`）は、同じインストールに含まれている必要があります。`moon`は`ar`を`PATH`からではなく、`cc`の隣から探します。
- UbuntuなどのDebian系システムでは、ディストリビューションのビルドツールをインストールします。

  ```shell
  sudo apt install build-essential
  ```

- バージョンマネージャ経由でインストールしたCコンパイラ（mise配下のcondaパッケージなど）は、この配置にならないことがあります。`ar`が無かったり、ターゲット接頭辞付きの名前だったりするためです。`cc`がそうしたコンパイラに解決されると、他のターゲットは動いてもネイティブビルドだけが失敗します。CツールチェーンはOSのパッケージマネージャでインストールし、それ以外のツールはバージョンマネージャに任せるのが確実です。

## 環境変数

| 変数 | 挙動 |
| --- | --- |
| `PATH` | 選択したinstall rootの`shims`と`bin`を先頭へ追加します。 |
| `MOON_TOOLCHAIN_ROOT` | 選択したimmutableなtoolchainとcoreを指します。 |
| `MOON_HOME` | 呼び出し元が管理する可変状態で、pluginはexportしません。 |

現行の`moon-lsp`と`moon-ide`はcore探索に`MOON_HOME`も参照するため、compatibility shimがそのprocessだけ上書きします。core bundleも隔離した一時値を使います。認証、package index、cacheは通常の`MOON_HOME`（一般には`~/.moon`）に残り、toolchain更新後も維持されます。

## 更新

新しいMoonBit releaseは、全対応platformで完全かつ整合することが自動検査で確認された後、このプラグインで利用可能になります。検査は1日1回実行されるため、upstreamの新しいreleaseは通常1日程度とCI時間で反映されます。

最新版が見つからない場合は、miseのcacheを更新してください。

```shell
mise cache clear
```

## ライセンス

本リポジトリのcodeはMIT Licenseです。MoonBit本体は公式配布元から直接downloadされ、本リポジトリのlicense対象には含まれません。第三者codeは[THIRD_PARTY_NOTICES](THIRD_PARTY_NOTICES)に記載しています。
