# Todo App

シンプルで使いやすいTODO管理アプリケーションです。

## 機能

- ユーザー登録・ログイン機能
- TODOの作成・編集・削除
- TODOの完了/未完了管理
- ユーザー別のTODO管理
- レスポンシブデザイン

## 技術スタック

- Ruby on Rails 7.1
- SQLite3
- bcrypt（パスワード暗号化）
- HTML/CSS/JavaScript

## セットアップ

### 前提条件

- Ruby 3.0以上
- Rails 7.1
- SQLite3

### インストール手順

1. リポジトリをクローン
```bash
git clone <repository-url>
cd todo_app3
```

2. 依存関係をインストール
```bash
bundle install
```

3. データベースを作成・マイグレーション実行
```bash
rails db:create
rails db:migrate
```

4. サーバーを起動
```bash
rails server
```

5. ブラウザで http://localhost:3000 にアクセス

## 使用方法

### 新規ユーザー登録

1. トップページの「新規登録」ボタンをクリック
2. 名前、メールアドレス、パスワードを入力
3. 登録完了後、自動的にログインされます

### TODOの管理

1. ログイン後、「マイTODO」ページでTODO一覧を確認
2. 「新しいTODO」ボタンでTODOを作成
3. 各TODOの「編集」ボタンで内容を変更
4. 「削除」ボタンでTODOを削除
5. チェックボックスで完了/未完了を切り替え

### プロフィール管理

1. 「プロフィール」ページでユーザー情報を確認
2. 「プロフィールを編集」で情報を更新

## データベース構造

### Users テーブル
- id: 主キー
- name: ユーザー名
- email: メールアドレス（ユニーク）
- password_digest: 暗号化されたパスワード
- created_at, updated_at: タイムスタンプ

### Todos テーブル
- id: 主キー
- title: TODOタイトル
- description: TODO説明
- completed: 完了フラグ
- user_id: ユーザーID（外部キー）
- created_at, updated_at: タイムスタンプ

## ライセンス

MIT License
