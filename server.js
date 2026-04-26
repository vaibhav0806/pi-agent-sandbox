const http = require('http');
const { exec } = require('child_process');
const path = require('path');

const PORT = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  res.setHeader('Content-Type', 'application/json');

  if (req.url === '/version' && req.method === 'GET') {
    exec('git rev-parse HEAD', { cwd: path.resolve(__dirname) }, (error, stdout, stderr) => {
      if (error) {
        res.statusCode = 500;
        res.end(JSON.stringify({ error: 'Failed to retrieve commit SHA' }));
        return;
      }
      const commit = stdout.trim();
      res.statusCode = 200;
      res.end(JSON.stringify({ commit }));
    });
    return;
  }

  res.statusCode = 404;
  res.end(JSON.stringify({ error: 'Not found' }));
});

if (require.main === module) {
  server.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
  });
}

module.exports = server;
