# vfox-moonbit

[English](README.md) | 日本語

[MoonBit](https://www.moonbitlang.com/) toolchainをmise(traditional vfox backend) またはstandalone vfoxから利用するためのプラグインです。

`latest`では最新の安定版がインストールされます。登録済みのバージョンは、完全なバージョン番号を指定してインストールすることもできます。

## インストール

### mise

```shell
mise use 'vfox:maya0513/vfox-moonbit@latest'
moon version
```

または、projectの`mise.toml`へ次の設定を追加してからインストールします。

```toml
[tools]
"vfox:maya0513/vfox-moonbit" = "latest"
```

```shell
mise install
moon version
```

CIでは最新の安定版miseを使用します。

### standalone vfox

GitHub Releaseからプラグインを追加します。

```shell
vfox add --source https://github.com/maya0513/vfox-moonbit/releases/download/v1.0.0/vfox-moonbit-1.0.0.zip moonbit
vfox install --yes moonbit@latest
vfox use moonbit@latest
moon version
```

CIではロック済みのvfox 1.xを確認します。対応するvfoxの最低バージョンは1.0.12です。

## バージョン

<!-- BEGIN GENERATED VERSIONS: maintained by scripts/update_latest.ts; do not edit -->
最新の安定版は`0.10.22+124d61d05`で、`latest`ではこれがインストールされます。現在のプレリリースは`1.0.0-rc2+ca74ebe6d`です。完全なバージョン番号を指定してインストールします。

```shell
mise install 'vfox:maya0513/vfox-moonbit@1.0.0-rc2+ca74ebe6d'
vfox install --yes 'moonbit@1.0.0-rc2+ca74ebe6d'
```

登録済みのバージョンは次の通りです。いずれも完全なバージョン番号で指定してインストールできます。`0.10.11+6ff76a5f9`、`0.10.13+cbb11c36f`、`0.10.14+7d59c7ec9`、`0.10.15+943464bfa`、`0.10.16+b1a0e846e`、`0.10.17+093cb8f9c`、`0.10.17+d971670cd`、`0.10.19+97801ee1b`、`0.10.19+bee578715`、`0.10.20+65efd5b93`、`0.10.21+06da1ed44`、`0.10.22+124d61d05`、`1.0.0-rc1+3c0520448`、`1.0.0-rc2+ca74ebe6d`。
<!-- END GENERATED VERSIONS -->

## 対応host

| Host | Toolchain | Core |
| --- | --- | --- |
| Linux x86_64、glibc | `tar.gz` | `tar.gz` |
| Linux arm64、glibc | `tar.gz` | `tar.gz` |
| macOS arm64 | `tar.gz` | `tar.gz` |
| Windows x86_64 | `zip` | `zip` |

macOS Intel、Windows ARM64 emulation、32-bit、musl/Alpine、その他OSは拒否します。NixOSは`nix-ld`などで公式のglibc-linked ELFを実行できる場合だけbest-effortです。

MoonBitのnative targetが必要とするplatform固有のtoolやlibraryは管理対象外です。Windowsのインストールでは、pathを安全に扱うためOS標準のWindows PowerShellを使います。

### ネイティブビルド

`native`ターゲットは単独では機械語を生成しません。`moon`がMoonBitのコードをCに変換し、hostにインストールされたCツールチェーンでリンクします。ネイティブビルドが動くよう、完全なシステムCツールチェーンを用意してください。

- Cコンパイラ（`cc`）とアーカイバ（`ar`）は、同じインストールに含まれている必要があります。`moon`は`ar`を`PATH`からではなく、`cc`の隣から探します。
- UbuntuなどのDebian系システムでは、ディストリビューションのビルドツールをインストールします。

  ```shell
  sudo apt install build-essential
  ```

- バージョンマネージャ経由でインストールしたCコンパイラ（mise配下のcondaパッケージなど）は、この配置にならないことがあります。`ar`が無かったり、ターゲット接頭辞付きの名前だったりするためです。`cc`がそうしたコンパイラに解決されると、他のターゲットは動いてもネイティブビルドだけが失敗します。CツールチェーンはOSのパッケージマネージャでインストールし、それ以外のツールはバージョンマネージャに任せるのが確実です。

## 環境変数と可変状態

| 値 | 挙動 |
| --- | --- |
| `PATH` | 選択したinstall rootの`shims`と`bin`を先頭へ追加します。 |
| `MOON_TOOLCHAIN_ROOT` | 選択したimmutableなtoolchainとcoreを指します。 |
| `MOON_HOME` | 呼び出し元が管理する可変状態で、pluginはexportしません。 |

現行の`moon-lsp`と`moon-ide`はcore探索に`MOON_HOME`も参照するため、compatibility shimがそのprocessだけ上書きします。core bundleも隔離した一時値を使います。認証、package index、cacheは通常の`MOON_HOME`（一般には`~/.moon`）に残り、toolchain更新後も維持されます。

## 最新版とcache

updaterは1日1回確認し、全対応platformで完全かつ整合するreleaseだけを昇格します。vfoxのAvailable cacheは最大12時間なので、upstream公開完了から通常最大約36時間とCI時間が反映目標です。

最新版が見つからない場合はcacheを更新できます。

```shell
mise cache clear
vfox config cache.availableHookDuration 0
vfox search moonbit
vfox config cache.availableHookDuration 12h
```

## License

本リポジトリのcodeはMIT Licenseです。MoonBit本体は公式配布元から直接downloadされ、本リポジトリのlicense対象には含まれません。第三者codeは[THIRD_PARTY_NOTICES](THIRD_PARTY_NOTICES)に記載しています。
