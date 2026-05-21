import json
import os

# FUNÇÕES AUXILIARES ========================================================================================================================================================


def escolherGrupo():
    valido = False

    while not valido:
        print("\n\n=========== MENU ===========")
        print("| 1. Alunos                |")
        print("| 2. Professores           |")
        print("============================")

        try:
            grupoInput = int(input("\n\n[1-2] Escolha: "))  # Pega a escolha

            if 1 <= grupoInput <= 2:  # Entre 1 e 2?
                valido = True  # Valida
            else:
                print("[ERRO! Digite um número inteiro de 1 a 2]")  # Mensagem de erro

        except ValueError:
            print(
                "[ERRO! Entrada inválida, digite um NÚMERO INTEIRO]"
            )  # Mensagem de erro

    if grupoInput == 1:
        return "alunos"
    else:
        return "professores"


def carregarDados():  # Ler JSON
    if os.path.exists("dadosGranularidade.json"):  # Se o arquivo existir:
        with (
            open("dadosGranularidade.json", "r", encoding="utf-8") as arquivo
        ):  # Abra o arquivo com permissão 'R' [SOMENTE LEITURA] com UTF-8, e armazena isso em 'arquivo'
            return json.load(
                arquivo
            )  # Retorna os dados carregados do 'arquivo' em JSON
    else:
        print("\n\n[ERRO! Path Inválido]")  # Mensagem de erro
        return []  # Retorna uma array nula


def salvarDados(dados):  # Salvar os dados no JSON
    with (
        open("dadosGranularidade.json", "w", encoding="utf-8") as arquivo
    ):  # Abra o arquivo com permissão 'W' [SOMENTE ESCRITA] com UTF-8, e armazena isso em 'arquivo'
        json.dump(
            dados, arquivo, indent=4, ensure_ascii=False
        )  # Armazena o valor de 'dados' no arquivo, com identação de 4 espaços e sem ASCII


def mostrarMenu():  # Mostrar o menu de ações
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
            opcaoInput = int(input("\n\n[1-5] Escolha: "))  # Pega a escolha

            if 1 <= opcaoInput <= 5:  # Entre 1 e 5?
                valido = True  # Valida
            else:
                print("[ERRO! Digite um número inteiro de 1 a 5]")  # Mensagem de erro

        except ValueError:
            print(
                "[ERRO! Entrada inválida, digite um NÚMERO INTEIRO]"
            )  # Mensagem de erro

    return opcaoInput


# FUNÇÕES DO CRUD ===========================================================================================================================================================


def criarPessoa(nome, idade, grupo):  # Gerando pessoas
    dados = carregarDados()  # Carregando os dados do JSON em 'dados'

    # Criando pessoa
    pessoa = {"nome": nome, "idade": idade}

    dados[grupo].append(pessoa)  # Push da nova pessoa no JSON no grupo correspondente
    salvarDados(dados)  # Salva o JSON

    print(
        f"[SUCESSO! {nome} ({idade}) cadastrado no JSON! No grupo ['{grupo}']]"
    )  # Mensagem de sucesso


def listarPessoas():  # Listando todas as pessoas do JSON
    dados = carregarDados()

    grupo = escolherGrupo()

    if not dados:  # Se dados estiver vazio:
        print("[ERRO! Nenhum registro encontrado]")
        return
    print(f"Lista de {grupo.upper()}:")

    index = 1
    for pessoa in dados[grupo]:
        print(f"ID: {index} | Nome: {pessoa['nome']} | Idade: {pessoa['idade']}")
        index = index + 1


def atualizarPessoa(
    id, novoNome, novaIdade, grupo
):  # Atualizando dados de uma pessoa especifica
    dados = carregarDados()

    if (id >= 0 and id <= len(dados[grupo])):  # Se ID da pessoa no banco corresponde com o ID passado nos parametros:
        dados[grupo][id] = {
            "nome" : novoNome,
            "idade" : novaIdade
        }
        salvarDados(dados)  # Salva os dados
        print(
            f"[SUCESSO! {novoNome} ({novaIdade}) atualizado no JSON!]"
        )  # Mensagem de sucesso
    else:
        print("[ERRO! Índice inválido]")


def deletarPessoa(id, grupo):  # Deletando pessoa especifica
    dados = carregarDados()

    if (id >= 0 and id <= len(dados[grupo])):  # Se ID da pessoa no banco corresponde com o ID passado nos parametros:
        dados[grupo].pop(id -1)
        salvarDados(dados)  # Salva os dados
        print(f"[SUCESSO!] Pessoa do ID {id} deletada!") # Mensagem sucesso
    else:
        print("[ERRO! Índice inválido]") # Mensagem erro



while True:
    opcaoUsuario = mostrarMenu()

    if opcaoUsuario == 1:
        print("\n\n")
        grupo = escolherGrupo()
        nome = input("Nome da pessoa: ")
        idade = int(input("Idade da pessoa: "))
        criarPessoa(nome, idade, grupo)
    elif opcaoUsuario == 2:
        print("\n\n")
        listarPessoas()
    elif opcaoUsuario == 3:
        print("\n\n")
        grupo = escolherGrupo()
        id = int(input("ID da pessoa a ser atualizada: "))
        novoNome = input("Novo nome da pessoa: ")
        novaIdade = int(input("Nova idade da pessoa: "))
        atualizarPessoa(id, novoNome, novaIdade, grupo)
    elif opcaoUsuario == 4:
        print("\n\n")
        grupo = escolherGrupo()
        id = int(input("ID da pessoa a ser deletada: "))
        deletarPessoa(id, grupo)
    else:
        break
