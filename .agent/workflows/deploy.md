---
description: Pull latest changes from GitHub to the VPS and restart the backend service.
---

1. Ensure your local changes are committed and pushed to GitHub.
2. Run the deployment sequence on the VPS:
   
// turbo
```powershell
node vps-exec.js exec "cd /var/www/backend && git pull && npm install && npx prisma generate && pm2 restart boq-backend"
```

3. Verify the service is running:
// turbo
```powershell
node vps-exec.js exec "pm2 status boq-backend"
```

4. Check the logs for any errors:
// turbo
```powershell
node vps-exec.js exec "pm2 logs boq-backend --lines 20"
```
