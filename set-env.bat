@echo off
REM 環境変数設定スクリプト

set PROJECT_ID=rpg-game-469005
set DATABASE_URL=mysql2://todo-app-user:TodoAppUser2024!@35.194.124.195:3306/todo_app3_production
set RAILS_MASTER_KEY=your_master_key_here
set RAILS_ENV=production
set RAILS_LOG_TO_STDOUT=true
set RAILS_SERVE_STATIC_FILES=true

echo 環境変数が設定されました。
echo PROJECT_ID: %PROJECT_ID%
echo DATABASE_URL: %DATABASE_URL%
echo RAILS_ENV: %RAILS_ENV%
