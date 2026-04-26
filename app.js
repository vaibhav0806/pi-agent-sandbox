const express = require('express');
const app = express();

app.get('/healthz', (_req, res) => {
  res.status(200).send('ok');
});

if (require.main === module) {
  const PORT = process.env.PORT || 3000;
  app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
  });
}

module.exports = app;
