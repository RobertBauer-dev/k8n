const express = require('express');
const os = require('os');

const app = express();
const PORT = process.env.PORT || 3000;
const HOSTNAME = os.hostname();

// Middleware
app.use(express.json());

// Health Check Endpoint
app.get('/health', (req, res) => {
  res.json({
    status: 'healthy',
    timestamp: new Date().toISOString(),
    hostname: HOSTNAME,
    pod: process.env.POD_NAME || 'unknown'
  });
});

// Main endpoint
app.get('/', (req, res) => {
  res.json({
    message: 'Willkommen bei der K8N Learning App!',
    version: '1.0.0',
    hostname: HOSTNAME,
    pod: process.env.POD_NAME || 'unknown',
    timestamp: new Date().toISOString(),
    environment: process.env.NODE_ENV || 'development'
  });
});

// Info endpoint
app.get('/info', (req, res) => {
  res.json({
    app: 'K8N Simple App',
    version: '1.0.0',
    hostname: HOSTNAME,
    pod: process.env.POD_NAME || 'unknown',
    nodeVersion: process.version,
    platform: process.platform,
    memory: process.memoryUsage(),
    uptime: process.uptime()
  });
});

// Start server
app.listen(PORT, '0.0.0.0', () => {
  console.log(`🚀 K8N Simple App läuft auf Port ${PORT}`);
  console.log(`📊 Health Check: http://localhost:${PORT}/health`);
  console.log(`ℹ️  Info: http://localhost:${PORT}/info`);
  console.log(`🏠 Hostname: ${HOSTNAME}`);
});
