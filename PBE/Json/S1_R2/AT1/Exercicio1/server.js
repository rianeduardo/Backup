const express = require("express");
const app = express();
const port = 3000;

app.get("/hello", (req, res) => {
  res.send(
    "Olá Mundo",
  );
});

app.listen(port, () => {
  console.log(
    `Servidor rodando na porta: ${port}\nEm: http://localhost:${port}`,
  );
});
