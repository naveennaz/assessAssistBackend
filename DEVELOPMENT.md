# Development Scripts Guide

## 🚀 Available npm Scripts

### Production Mode

```bash
npm start
```
- Builds the entire project from scratch
- Starts the application in production mode
- Use this when you want a clean start

### Development Mode (Recommended)

```bash
npm run dev
```
**This is the BEST option for development!**
- Runs TypeScript compiler in watch mode
- Automatically restarts server when files change
- Detects changes in `src/` folder
- Rebuilds and reloads automatically
- Shows real-time compilation errors

### Alternative Development Mode

```bash
npm run start:dev
```
- Watches `src/` folder for TypeScript changes
- Rebuilds and restarts on each change
- Uses nodemon for auto-restart

### Watch Mode (Build Only)

```bash
npm run build:watch
```
- Continuously compiles TypeScript to JavaScript
- Does NOT restart the server
- Useful if you want to run server separately

## 📋 How to Use

### For Daily Development

1. **Start development server:**
   ```bash
   npm run dev
   ```

2. **Make changes to any file in `src/`**

3. **Save the file** - The server will automatically:
   - Detect the change
   - Rebuild the TypeScript
   - Restart the server
   - Show you any errors

4. **Refresh your browser/API client** to see changes

### For Testing

```bash
npm test
```
- Runs all tests
- Automatically rebuilds before testing

### For Production Deployment

```bash
npm run build
npm start
```

## 🔧 What Each Script Does

| Script | What It Does |
|--------|-------------|
| `npm start` | Clean build + start (production) |
| `npm run dev` | **Auto-rebuild + auto-restart (best for development)** |
| `npm run start:dev` | Watch src + rebuild + restart on changes |
| `npm run start:watch` | Watch dist folder and restart on changes |
| `npm run build` | Build once |
| `npm run build:watch` | Continuously build on changes |
| `npm run clean` | Remove build artifacts |
| `npm run rebuild` | Clean + build |

## 💡 Pro Tips

1. **Use `npm run dev` for development** - It's the fastest workflow
2. **Check terminal for errors** - TypeScript errors will show immediately
3. **Server restarts on every save** - No need to manually stop/start
4. **Changes take 1-2 seconds** - Wait a moment after saving before testing

## 🐛 Troubleshooting

**Server not restarting?**
- Check if nodemon is running (you'll see "watching for file changes")
- Make sure you saved the file (Cmd+S / Ctrl+S)

**Build errors?**
- Check the terminal for TypeScript compilation errors
- Fix the errors and save - it will rebuild automatically

**Port already in use?**
- Stop the running server (Ctrl+C)
- Or change PORT in `.env` file

## 📝 Example Workflow

```bash
# Terminal 1: Start development server
cd assessAssistBckend
npm run dev

# Terminal 2: Make changes
# Edit src/controllers/patient.controller.ts
# Save file (Cmd+S)
# Watch Terminal 1 - server rebuilds and restarts automatically
# Test API at http://localhost:3000/explorer
```

## ⚡ Quick Commands

```bash
# Start development with auto-reload
npm run dev

# Build for production
npm run build

# Run in production
npm start

# Run tests
npm test

# Clean everything and rebuild
npm run rebuild
```

---

**Recommended:** Always use `npm run dev` during development for the best experience! 🎯
