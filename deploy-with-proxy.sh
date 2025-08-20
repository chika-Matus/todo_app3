#!/bin/bash

# Google Cloud Run デプロイスクリプト (Cloud SQL Proxy 使用)

echo "🚀 Google Cloud Run にデプロイを開始します..."

# プロジェクトIDを設定
PROJECT_ID="rpg-game-469005"
REGION="asia-northeast1"
SERVICE_NAME="todo-app"

echo "📋 Google Cloud Project を設定中..."
gcloud config set project $PROJECT_ID

echo "🐳 Docker イメージをビルド中..."
docker build -t gcr.io/$PROJECT_ID/$SERVICE_NAME .

echo "📤 イメージを Google Container Registry にプッシュ中..."
docker push gcr.io/$PROJECT_ID/$SERVICE_NAME

echo "☁️ Cloud Run サービスをデプロイ中 (Cloud SQL Proxy 使用)..."
gcloud run deploy $SERVICE_NAME \
  --image gcr.io/$PROJECT_ID/$SERVICE_NAME \
  --platform managed \
  --region $REGION \
  --allow-unauthenticated \
  --add-cloudsql-instances $PROJECT_ID:$REGION:todo-app-mysql \
  --set-env-vars "RAILS_ENV=production" \
  --set-env-vars "RAILS_LOG_TO_STDOUT=true" \
  --set-env-vars "RAILS_SERVE_STATIC_FILES=true" \
  --set-env-vars "DATABASE_URL=mysql2://todo-app-user:TodoAppUser2024!@localhost:3306/todo_app3_production" \
  --set-env-vars "CLOUDSQL_INSTANCE=$PROJECT_ID:$REGION:todo-app-mysql" \
  --memory 1Gi \
  --cpu 1 \
  --max-instances 10

echo "✅ デプロイ完了！"
echo "🌐 サービスURL:"
gcloud run services describe $SERVICE_NAME --region=$REGION --format="value(status.url)"
