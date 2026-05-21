const express = require("express");
const app = express();
const port = 3000;

let tarefas = [{id: 1, nome: "Jogar Lixo"}, {id:2, nome: "Lavar Louça"}]

app.use(express.json())

const middleware = (req, res, next) => {
  const data = new Date().toISOString();
  console.log(`[${data}] Requisição: ${req.method} em ${req.url}`)
  next()
}

app.use(middleware)

app.get("/tarefas", (req, res) => {
  res.send(
    tarefas
  );
});

app.post("/tarefas", (req, res) => {
  const tarefa = req.body
  console.log(`Tarefa criada = ${tarefa.nome}`)
  tarefas.push(tarefa)
  res.status(200).json({
    "mensagem": "Tarefa criada",
    "data": tarefa
  })
})

app.delete("/tarefas/:id", (req, res) => {
  const id = req.params.id;
  tarefas = tarefas.filter(t => t.id !== parseInt(id))
  console.log(`Tarefa ID${id} deletada`)
  res.status(200).json({
    "mensagem": `Produto ${id} deletado`
  });
})

app.listen(port, () => {
  console.log(
    `Servidor rodando na porta: ${port}\nEm: http://localhost:${port}`,
  );
});
