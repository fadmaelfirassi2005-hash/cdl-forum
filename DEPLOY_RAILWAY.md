# 🚀 Deploy CDL Forum on Railway (Free)

## Step 1 — Create accounts
- GitHub: https://github.com/signup
- Railway: https://railway.app (login with GitHub)

## Step 2 — Push project to GitHub
```bash
cd forum-new
git init
git add .
git commit -m "CDL Forum initial"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/cdl-forum.git
git push -u origin main
```

## Step 3 — Create MySQL on Railway
1. Railway → **New Project** → **Deploy a template** → **MySQL**
2. Wait for MySQL to start
3. Click MySQL service → **Variables** tab → copy:
   - `MYSQL_URL` (format: jdbc:mysql://HOST:PORT/railway)
   - `MYSQL_USER`
   - `MYSQL_PASSWORD`

## Step 4 — Import database
1. MySQL service → **Connect** tab → copy the connection string
2. Run `init.sql` via MySQL client or Railway's query runner

## Step 5 — Deploy the app
1. Railway → **New Service** → **GitHub Repo** → select your repo
2. Add environment variables:
   - `MYSQL_URL` = jdbc:mysql://HOST:PORT/railway?useSSL=false&allowPublicKeyRetrieval=true
   - `MYSQL_USER` = your mysql user
   - `MYSQL_PASSWORD` = your mysql password
3. Railway will build the Dockerfile automatically
4. Click the generated URL → your forum is live! 🎉

## Local development (Eclipse)
- DBConnection.java uses localhost:3306/cdl_forum when Railway env vars are absent
- No changes needed to run locally
