const express = require("express");
const app = express();
const port = 3000;

let tarefas = [
  { id: 1, nome: "Jogar Lixo" },
  { id: 2, nome: "Lavar Louça" },
];

app.use(express.json());

const middleware = (req, res, next) => {
  const data = new Date().toISOString();
  console.log(`[${data}] Requisição: ${req.method} em ${req.url}`);
  next();
};

app.use(middleware);

app.get("/tarefas", (req, res) => {
  res.send(tarefas);
});

app.post("/tarefas", (req, res) => {
  const tarefa = req.body;
  tarefas.push(tarefa);
  res.status(200).json({ mensagem: "Tarefa criada", data: tarefa });
});

app.delete("/tarefas/:id", (req, res, next) => {
  const id = parseInt(req.params.id);
  const tarefaExiste = tarefas.find((t) => t.id === id);

  if (!tarefaExiste) {
    const erro = new Error(`Tarefa com ID ${id} não encontrada!`);
    erro.status = 404;
    return next(erro);
  }

  tarefas = tarefas.filter((t) => t.id !== id);
  res.status(200).json({ mensagem: `Tarefa ${id} deletada` });
});

app.use((err, req, res, next) => {
  const status = err.status || 500;
  console.error(`[ERRO]: ${err.message}`);

  res.status(status).json({
    erro: true,
    mensagem: err.message,
  });
});

app.listen(port, () => {
  console.log(`Servidor rodando em: http://localhost:${port}`);
});
