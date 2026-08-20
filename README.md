# ExampleMMNumberKeyboard

iOSで、古いキーボード用ライブラリ [MMNumberKeyboard](https://github.com/matmartinez/MMNumberKeyboard) をCocoaPodsでインストールしSwiftUIで使うサンプル

### 動作確認環境 (2026年8月)

- Xcode 26.3

- CocoaPods 1.17.0

- iOSシミュレーター iPad 10th (OS 26.4.1)

- 実機 iPad 10th (OS 26.6)

<br>

### 動かす手順

- リポジトリトップでターミナルを開き `pod install` 実行

- Xcodeで `ExampleMMNumberKeyboard.xcworkspace` を開く

- TARGETS > Signing & Capabilities > Team に自分のを設定

- これでビルド＆実行できるはず

<br>

### 制約

- 画面レイアウトが変

- 画面上部・下部の `Amount` `Current Value` 欄に値が入らない

- ビルド時、ライブラリの中からWarningが若干出る

<br>

---
