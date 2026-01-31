const { Client } = require('ssh2');
const fs = require('fs');
const path = require('path');

const config = {
    host: '72.62.254.29',
    port: 22,
    username: 'root',
    password: 'Hosting###123'
};

function execute(command) {
    return new Promise((resolve, reject) => {
        const conn = new Client();
        conn.on('ready', () => {
            console.log('Client :: ready');
            let output = '';
            conn.exec(command, (err, stream) => {
                if (err) return reject(err);
                stream.on('close', (code, signal) => {
                    conn.end();
                    resolve({ code, output });
                }).on('data', (data) => {
                    output += data;
                    process.stdout.write(data);
                }).stderr.on('data', (data) => {
                    output += data;
                    process.stderr.write(data);
                });
            });
        }).on('error', reject).connect(config);
    });
}

function putFile(localPath, remotePath) {
    return new Promise((resolve, reject) => {
        const conn = new Client();
        conn.on('ready', () => {
            console.log('SFTP (PUT) :: ready');
            conn.sftp((err, sftp) => {
                if (err) return reject(err);
                sftp.fastPut(localPath, remotePath, (err) => {
                    if (err) return reject(err);
                    conn.end();
                    resolve();
                });
            });
        }).on('error', reject).connect(config);
    });
}

function getFile(remotePath, localPath) {
    return new Promise((resolve, reject) => {
        const conn = new Client();
        conn.on('ready', () => {
            console.log('SFTP (GET) :: ready');
            conn.sftp((err, sftp) => {
                if (err) return reject(err);
                sftp.fastGet(remotePath, localPath, (err) => {
                    if (err) return reject(err);
                    conn.end();
                    resolve();
                });
            });
        }).on('error', reject).connect(config);
    });
}

const mode = process.argv[2];
if (mode === 'exec') {
    const cmd = process.argv.slice(3).join(' ');
    execute(cmd).then(res => process.exit(res.code)).catch(err => { console.error(err); process.exit(1); });
} else if (mode === 'put') {
    const local = process.argv[3];
    const remote = process.argv[4];
    putFile(local, remote).then(() => { console.log('File uploaded'); process.exit(0); }).catch(err => { console.error(err); process.exit(1); });
} else if (mode === 'get') {
    const remote = process.argv[3];
    const local = process.argv[4];
    getFile(remote, local).then(() => { console.log('File downloaded'); process.exit(0); }).catch(err => { console.error(err); process.exit(1); });
} else {
    console.error('Usage: \n  node vps-exec.js exec "<command>"\n  node vps-exec.js put <local> <remote>\n  node vps-exec.js get <remote> <local>');
    process.exit(1);
}
