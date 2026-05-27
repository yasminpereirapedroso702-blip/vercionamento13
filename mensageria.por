algoritmo "MensageiroDoPipelineLocal"

// --- Nosso "Canal" de Alertas ---
procedimento enviarAlerta(status: caractere, texto: caractere)
inicio
    escreval("") // Linha em branco para espaçamento
    se (status = "sucesso") entao
        escreval("✅ --- ALERTA DE SUCESSO ---")
        escreval("   Mensagem: ", texto)
        escreval("---------------------------")
    senao
        escreval("❌ --- ALERTA DE ERRO ---")
        escreval("   Mensagem: ", texto)
        escreval("-----------------------")
    fimse
    escreval("") // Linha em branco para espaçamento
fimprocedimento

// --- Função que Simula o Build ---
funcao executarBuild() : logico
var
    resultado: inteiro
inicio
    // Sorteia 1 (sucesso) ou 2 (falha) para simular o resultado do build
    resultado <- randi(2)
    
    se (resultado = 1) entao
        retorne verdadeiro
    senao
        retorne falso
    fimse

fimfuncao

// --- Programa Principal ---
var
    buildSucesso: logico
inicio
    // Executa o build e armazena o resultado
    buildSucesso <- executarBuild()

    // Envia o alerta correspondente com base no resultado
    se (buildSucesso) entao
        enviarAlerta("sucesso", "O build da versão 1.2.0 foi concluído.")
    senao
        enviarAlerta("erro", "O build falhou no commit 'a3b1c9'.")
    fimse

fimalgoritmo
