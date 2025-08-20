# Google Cloud Run デプロイ手順

## 前提条件

1. **Google Cloud SDK** がインストールされている
2. **Docker** がインストールされている
3. **Google Cloud Project** が作成されている
4. **Cloud Run API** が有効になっている

## セットアップ手順

### 1. Google Cloud SDK の認証

```bash
gcloud auth login
gcloud config set project YOUR_PROJECT_ID
```

### 2. 必要なAPIを有効化

```bash
gcloud services enable run.googleapis.com
gcloud services enable cloudbuild.googleapis.com
gcloud services enable containerregistry.googleapis.com
```

### 3. 環境変数の設定

`env.example` ファイルを参考に、以下の環境変数を設定してください：

```bash
export PROJECT_ID="your-project-id"
export DATABASE_URL="mysql2://username:password@host:port/database_name"
export RAILS_MASTER_KEY="your_master_key_here"
```

### 4. Rails Master Key の生成

```bash
rails credentials:edit
```

## デプロイ方法

### 方法1: スクリプトを使用（推奨）

```bash
chmod +x deploy.sh
./deploy.sh
```

### 方法2: 手動でデプロイ

```bash
# 1. Docker イメージをビルド
docker build -t gcr.io/$PROJECT_ID/todo-app .

# 2. イメージをプッシュ
docker push gcr.io/$PROJECT_ID/todo-app

# 3. Cloud Run にデプロイ
gcloud run deploy todo-app \
  --image gcr.io/$PROJECT_ID/todo-app \
  --platform managed \
  --region asia-northeast1 \
  --allow-unauthenticated \
  --set-env-vars "RAILS_ENV=production" \
  --set-env-vars "RAILS_LOG_TO_STDOUT=true" \
  --set-env-vars "RAILS_SERVE_STATIC_FILES=true" \
  --set-env-vars "DATABASE_URL=$DATABASE_URL" \
  --set-env-vars "RAILS_MASTER_KEY=$RAILS_MASTER_KEY" \
  --memory 1Gi \
  --cpu 1 \
  --max-instances 10
```

### 方法3: Cloud Build を使用

```bash
gcloud builds submit --config cloudbuild.yaml .
```

## データベース設定

### Cloud SQL (MySQL) を使用する場合

1. Cloud SQL インスタンスを作成
2. データベースを作成
3. ユーザーを作成
4. 接続情報を `DATABASE_URL` に設定

```bash
export DATABASE_URL="mysql2://username:password@/database_name?host=/cloudsql/project:region:instance"
```

## トラブルシューティング

### よくある問題

1. **権限エラー**
   ```bash
   gcloud auth application-default login
   ```

2. **イメージプッシュエラー**
   ```bash
   gcloud auth configure-docker
   ```

3. **データベース接続エラー**
   - Cloud SQL Proxy を使用しているか確認
   - ファイアウォール設定を確認

### ログの確認

```bash
gcloud logs read --project=$PROJECT_ID --limit=50
```

## 更新デプロイ

アプリケーションを更新する場合は、同じ手順で再デプロイしてください：

```bash
./deploy.sh
```

## 削除

サービスを削除する場合：

```bash
gcloud run services delete todo-app --region=asia-northeast1
```
