// [Export Class => Permite IMPORT da classe]

export class TarefaModel {
  constructor () {
    this.tarefas = []
    this.currentId = 1
  }

  // [Métodos]

  addTarefa(titulo) {
    const newTarefa = {
      id: this.currentId++,
      titulo: titulo,
      concluida: false
    }
    this.tarefas.push(newTarefa)
  }

  getTarefas() {
    return this.tarefas
  }

  atualizarTarefa(id) {
    const tarefa = this.tarefas.find(tarefa => tarefa.id === id)

    if (tarefa) {
      tarefa.concluida = !this.tarefas.concluida
    }
  }

  removerTarefa(id) {
    this.tarefas = this.tarefas.filter(tarefa => tarefa.id != id)
  }
}
