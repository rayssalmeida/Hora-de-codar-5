programa
{
	
   	real saldo = 1000.00
   	cadeia nomeUsuario
   	inteiro senha

	funcao inicio() {

		escreva("Digite o seu nome: ")
		leia(nomeUsuario) 
		escreva("Digite sua senha: ")
		leia(senha)

		se(senha == 3589) {
		escreva("\nOlá ", nomeUsuario, ", é um prazer ter você por aqui!\n\n")
		menu()
		
		} senao {
			escreva("Senha incorreta! Tente novamente.")
			inicio()
		}
		
	}

	 funcao menu() {
       
       inteiro opcao 
	 	
		escreva("\n\n========== MENU PRINCIPAL =============\n")
		escreva("1 - Saldo\n")
		escreva("2 - Extrato\n")
		escreva("3 - Saque\n")
		escreva("4 - Depósito\n")
		escreva("5 - Transferência\n")
		escreva("6 - Sair\n")
		escreva("=======================================\n")
		escreva("Escolha uma opção: ")
		leia(opcao)


    		se (opcao == 1) {
    			verSaldo()
    		} senao se (opcao == 2) {
			verExtrato()
    		} senao se (opcao == 3) {
			fazerSaque()
    		} senao se (opcao == 4) {
			fazerDeposito()
    		} senao se (opcao == 5) {
    			fazerTransferencia()
    		} senao se (opcao == 6) {
    			sair()
    		} senao {
			erro()
    		}

	}

	funcao verSaldo(){
	    escreva("Seu saldo atual é: ", saldo, "\n")
	   
	}
	
	funcao verExtrato() {
		
	   escreva("\n============ EXTRATO ============\n")
        escreva("1. Compra no mercado: -R$ 150,00\n")
        escreva("2. Depósito: +R$ 500,00\n")
        escreva("3. Transferência recebida: +R$ 200,00\n")
        escreva("4. Pagamento de conta: -R$ 300,00\n")
        escreva("5. Saldo atual: R$ ", saldo, "\n")
        escreva("=================================\n")
	}
	
	funcao fazerSaque(){
	
		real saque
	
		escreva("Qual o valor para saque?: ")
		leia(saque)
	
		se (saque <= 0){
	        escreva("Operação não autorizada: Valor inválido.\n")
	        fazerSaque()

		} senao se (saque > saldo) {
            escreva("\nOperação não autorizada: Saldo insuficiente!\n")
            escreva("Saldo disponível: R$ ", saldo, "\n")
            
		} senao {
			saldo = saldo - saque
			escreva("\nSaque de R$ ", saque, " realizado com sucesso!\n")
               escreva("Novo saldo: R$ ", saldo, "\n")
		
		}
	}

		
	funcao fazerDeposito() {

		real deposito
		
		escreva("Qual o valor para depósito? ")
		leia(deposito)
		
		se (deposito <= 0){
			escreva("Por favor, informe um número válido.\n")
			fazerDeposito()
		} senao {
			saldo = saldo + deposito
			verSaldo()
		}
	}

	funcao fazerTransferencia() {
	
	     real transferencia
	     cadeia destinatario

	     escreva("\nDigite o nome do destinatário: ")
	     leia(destinatario)
	     escreva("Digite o valor da transferência: \n")
	     leia(transferencia)

	     se (transferencia <=0){
	     	escreva("Por favor, informe um número válido.\n")
	     	leia(transferencia)
	     } senao se (transferencia > saldo) {
	     	escreva("\nOperação não autorizada: Saldo insuficiente.\n")
	     	escreva("Saldo disponível: R$ ", saldo, "\n")
	     }senao {
	     	saldo = saldo - transferencia
	     	escreva("Transferência de: R$ ", saldo, " realizada com sucesso!\n")
	     	escreva("Novo saldo: R$ ", saldo, "\n")
	     }
	}
	funcao erro() {
		escreva("Opção Inválida")
		inicio()
	}

	funcao sair(){
		escreva("Programa encerrado")
	}
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 1175; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */