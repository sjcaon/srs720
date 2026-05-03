# Deployment Guide: SRS Digital Shop 🚀

This project is fully ready for production deployment on Vercel. Follow these step-by-step instructions to get your e-commerce platform live.

## 1. Prepare Your Environment Variables

When deploying to Vercel, you will need to inject your Firebase configuration as environment variables.
Refer to the `.env.example` file in the root directory for the exact keys you need. 

In your `src/firebase.ts`, the hardcoded values should ideally be replaced with `import.meta.env.VITE_FIREBASE_API_KEY`, etc. (If you haven't swapped them, Vercel will still deploy the hardcoded ones, but environment variables are best practice for security).

## 2. Push Your Code to GitHub

Open your terminal in the root directory of this project and run the following commands to initialize a repository and push your code:

```bash
# 1. Initialize git if you haven't already
git init

# 2. Add all your files to staging
git add .

# 3. Commit your changes
git commit -m "Initial commit: Ready for Production"

# 4. Link to your GitHub repository (replace URL with your actual repo)
git remote add origin https://github.com/your-username/srs-digital-shop.git

# 5. Push the code
git branch -M main
git push -u origin main
```

## 3. Deploy to Vercel

1. **Log in to Vercel**: Go to [vercel.com](https://vercel.com/) and log in with your GitHub account.
2. **Add New Project**: Click the **"Add New"** button and select **"Project"**.
3. **Import Repository**: Find the `srs-digital-shop` repository you just pushed and click **"Import"**.
4. **Configure Project**:
   - Framework Preset: Vercel should automatically detect **Vite**.
   - Build Command: `npm run build`
   - Output Directory: `dist`
5. **Environment Variables**: Expand the "Environment Variables" section. Add the keys from `.env.example` and paste your actual Firebase values.
6. **Deploy**: Click the **"Deploy"** button!

## 4. Post-Deployment

Because we included a `vercel.json` file in the root directory, your React Router dynamic paths (like `/checkout` or `/admin`) are automatically configured. If a user refreshes the page on those routes, Vercel will correctly rewrite the request to `index.html` preventing any `404 Not Found` errors.

Congratulations! Your site is live! 🎉
