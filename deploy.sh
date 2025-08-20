#!/bin/bash

# Google Cloud Run デプロイスクリプト

# 設定
PROJECT_ID="rpg-game-469005"  # あなたのGoogle Cloud Project IDに変更してください
SERVICE_NAME="todo-app"
REGION="asia-northeast1"  # 東京リージョン
IMAGE_NAME="gcr.io/$PROJECT_ID/$SERVICE_NAME"

echo "🚀 Google Cloud Run にデプロイを開始します..."

# 1. Google Cloud Project を設定
echo "📋 Google Cloud Project を設定中..."
gcloud config set project $PROJECT_ID

# 2. Docker イメージをビルド
echo "🐳 Docker イメージをビルド中..."
docker build -t $IMAGE_NAME .

# 3. イメージを Google Container Registry にプッシュ
echo "📤 イメージを Google Container Registry にプッシュ中..."
docker push $IMAGE_NAME

# 4. Cloud Run サービスをデプロイ
echo "☁️ Cloud Run サービスをデプロイ中..."
gcloud run deploy $SERVICE_NAME \
  --image $IMAGE_NAME \
  --platform managed \
  --region $REGION \
  --allow-unauthenticated \
  --set-env-vars "RAILS_ENV=production" \
  --set-env-vars "RAILS_LOG_TO_STDOUT=true" \
  --set-env-vars "RAILS_SERVE_STATIC_FILES=true" \
  --set-env-vars "DATABASE_URL=$DATABASE_URL" \
  --set-env-vars "RAILS_MASTER_KEY=$RAILS_MASTER_KEY" \
  --memory 1Gi \
  --cpu 1 \
  --max-instances 10

echo "✅ デプロイが完了しました！"
echo "🌐 サービスURL: $(gcloud run services describe $SERVICE_NAME --region=$REGION --format='value(status.url)')"
