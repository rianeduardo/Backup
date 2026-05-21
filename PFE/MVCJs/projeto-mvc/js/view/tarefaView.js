export class TarefaView {
  constructor() {
    this.tarefaInput = document.getElementById("tarefaInput");
    this.addTarefaBtn = document.getElementById("addTarefaBtn");
    this.listaTarefas = document.getElementById("listaTarefas");
    this.mensagem = document.getElementById("mensagem");
  }

  getValor() {
    return this.tarefaInput.value.trim();
  }

  clearInput() {
    this.tarefaInput.value = "";
  }

  showMsg(text) {
    this.mensagem.textContent = text;
    this.mensagem.classList.add("show");
    setTimeout(() => {
      this.mensagem.classList.remove("show");
    }, 3000);
  }

  renderTarefa(tarefas, atualizar, remover) {
    this.listaTarefas.innerHTML = "";

    tarefas.forEach((tarefa) => {
      const tarefaRender = document.createElement("li");

      if (tarefa.concluida) {
        tarefaRender.classList.add("concluida");
      }

      const tituloTarefa = document.createElement("span");
      tituloTarefa.textContent = tarefa.titulo;

      const action = document.createElement("div");
      action.classList.add("action");

      const btnConcluir = document.createElement("button");
      btnConcluir.textContent = tarefa.concluida ? "Desfazer" : "Concluir"
      btnConcluir.addEventListener('click', () => atualizar(tarefa.id))
      action.appendChild(btnConcluir);

      const btnRemover = document.createElement("button")
      btnRemover.classList.add("btnRemover")
      const icon = document.createElement("i")
      icon.classList.add("fa-solid", "fa-trash")
      btnRemover.appendChild(icon)
      btnRemover.addEventListener('click', () => remover(tarefa.id))
      action.appendChild(btnRemover)

      tarefaRender.appendChild(tituloTarefa);
      tarefaRender.appendChild(action);

      this.listaTarefas.appendChild(tarefaRender);
    });
  }
}
