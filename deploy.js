const { execSync } = require('child_process');

console.log('--- Starting VPS Deployment Workflow ---');

try {
    // 1. Check for local changes (optional but good practice)
    /*
    console.log('[1/3] Checking git status...');
    const status = execSync('git status --short').toString();
    if (status) {
        console.log('⚠️ You have uncommitted local changes. Please commit and push to GitHub first.');
    }
    */

    // 2. Trigger VPS Update
    console.log('[2/3] Updating VPS from GitHub...');
    const deployCmd = 'node vps-exec.js exec "cd /var/www/backend && git pull && npm install && npx prisma generate && npx prisma migrate deploy && pm2 restart boq-backend"';
    console.log(`Executing: ${deployCmd}`);
    const deployOutput = execSync(deployCmd, { stdio: 'inherit' });

    // 3. Verify Status
    console.log('[3/3] Verifying deployment...');
    execSync('node vps-exec.js exec "pm2 status boq-backend"', { stdio: 'inherit' });

    console.log('\n✅ Deployment finished successfully!');
} catch (error) {
    console.error('\n❌ Deployment failed!');
    console.error(error.message);
}
