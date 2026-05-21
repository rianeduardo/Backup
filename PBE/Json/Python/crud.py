import json
import os

# FUNÇÕES AUXILIARES ========================================================================================================================================================

def carregarDados(): # Ler JSON
    if os.path.exists('dados.json'): # Se o arquivo existir:
        with open ('dados.json', 'r', encoding='utf-8') as arquivo: # Abra o arquivo com permissão 'R' [SOMENTE LEITURA] com UTF-8, e armazena isso em 'arquivo'
            return json.load(arquivo) # Retorna os dados carregados do 'arquivo' em JSON
    else:
        print("\n\n[ERRO! Path Inválido]") # Mensagem de erro
        return [] # Retorna uma array nula

def salvarDados(dados): # Salvar os dados no JSON
    with open ('dados.json', 'w', encoding='utf-8') as arquivo: # Abra o arquivo com permissão 'W' [SOMENTE ESCRITA] com UTF-8, e armazena isso em 'arquivo'
        json.dump(dados, arquivo, indent=4, ensure_ascii=False) # Armazena o valor de 'dados' no arquivo, com identação de 4 espaços e sem ASCII
    
def mostrarMenu(): # Mostrar o menu de ações
    valido = False
    
    while not valido:
        print("\n\n=========== MENU ===========")
        print("| 1. Cadastrar             |")
        print("| 2. Listar                |")
        print("| 3. Atualizar             |")
        print("| 4. Deletar               |")
        print("| 5. Sair                  |")
        print("============================")

        try:
            opcaoInput = int(input("\n\n[1-5] Escolha: ")) # Pega a escolha

            if 1 <= opcaoInput <= 5: # Entre 1 e 5?
                valido = True # Valida
            else:
                print("[ERRO! Digite um número inteiro de 1 a 5]") # Mensagem de erro

        except ValueError:
            print("[ERRO! Entrada inválida, digite um NÚMERO INTEIRO]") # Mensagem de erro
        
    return opcaoInput


# FUNÇÕES DO CRUD ===========================================================================================================================================================

def criarPessoa(nome, idade): # Gerando pessoas
    dados = carregarDados() # Carregando os dados do JSON em 'dados'

    # Gerando ID
    novoId = 1
    if dados:
        novoId = dados[-1]["id"] + 1 # Novo ID = Último ID inscrito no JSON + 1
    
    pessoa = {
        "id" : novoId,
        "nome" : nome,
        "idade" : idade
    }

    dados.append(pessoa) # Push da nova pessoa no JSON
    salvarDados(dados) # Salva o JSON

    print(f"[SUCESSO! {nome} ({idade}) cadastrado no JSON!]") # Mensagem de sucesso

def listarPessoas(): # Listando todas as pessoas do JSON
    dados = carregarDados()

    if not dados: # Se dados estiver vazio:
        print("[ERRO! Nenhum registro encontrado]")
        return

    for pessoa in dados: # Pra cada pessoa nos dados:
        print(f"ID: {pessoa['id']} | Nome: {pessoa['nome']} | Idade: {pessoa['idade']}")

def atualizarPessoa(id, novoNome, novaIdade): # Atualizando dados de uma pessoa especifica
    dados = carregarDados()

    for pessoa in dados: # Pra cada pessoa nos dados
        if pessoa["id"] == id: # Se ID da pessoa no banco corresponde com o ID passado nos parametros:
            pessoa["nome"] = novoNome # Atribui novo nome
            pessoa["idade"] = novaIdade # Atribui nova idade
            salvarDados(dados) # Salva os dados
            print(f"[SUCESSO! {novoNome} ({novaIdade}) atualizado no JSON!]") # Mensagem de sucesso

def deletarPessoa(id): # Deletando pessoa especifica
    dados = carregarDados()

    # Criando uma nova lista SEM O ID INFORMADO
    dados = [pessoa for pessoa in dados if pessoa["id"] != id]
    salvarDados(dados)
    print(f"[SUCESSO!] Pessoa do ID {id} deletada!")

while True:
    opcaoUsuario = mostrarMenu()

    if opcaoUsuario == 1:
        print("\n\n")
        nome = input("Nome da pessoa: ")
        idade = int(input("Idade da pessoa: "))
        criarPessoa(nome, idade)
    elif opcaoUsuario == 2:
        print("\n\n")
        listarPessoas()
    elif opcaoUsuario == 3:
        print("\n\n")
        id = int(input("ID da pessoa a ser atualizada: "))
        novoNome = input("Novo nome da pessoa: ")
        novaIdade = int(input("Nova idade da pessoa: "))
        atualizarPessoa(id, novoNome, novaIdade)
    elif opcaoUsuario == 4:
        print("\n\n")
        id = int(input("ID da pessoa a ser deletada: "))
        deletarPessoa(id)
    else:
        break