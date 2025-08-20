#!/bin/bash
set -e

echo "🚀 SQLite用Railsアプリケーションを起動中..."

# データベースを作成（存在しない場合）
echo "📊 データベースを作成中..."
bundle exec rails db:create

# マイグレーションを実行
echo "🔄 データベースマイグレーションを実行中..."
bundle exec rails db:migrate

# Railsサーバーを起動
echo "🌐 Railsサーバーを起動中..."
bundle exec rails server -b 0.0.0.0 -p 8080
