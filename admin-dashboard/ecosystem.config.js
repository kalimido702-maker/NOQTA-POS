module.exports = {
    apps: [{
        name: 'pos-admin',
        script: 'npm',
        args: 'start',
        env: {
            PORT: 4060,
            NODE_ENV: 'production'
        }
    }]
}