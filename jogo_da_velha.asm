; ==================================================
;              JOGO DA VELHA - ASSEMBLY 8086
; ==================================================
; Disciplina: Organizacao de Sistemas Computacionais
; Curso: Engenharia da Computacao
; Universidade: PUC-Campinas
;
; Modos de jogo:
;   1 - Jogador contra jogador
;   2 - Jogador contra computador
;
; Arquitetura: Intel 8086 - 16 bits
; ==================================================

.8086
.model small
.stack 100h

; ==================================================
; SEGMENTO DE DADOS
; ==================================================

.data

; Mensagens do menu principal

menu db 13,10,'===== JOGO DA VELHA =====',13,10
     db '1 - Dois jogadores',13,10
     db '2 - Contra computador',13,10
     db '0 - Sair',13,10
     db 'Escolha uma opcao: $'

; Mensagens utilizadas durante o jogo

msg_marca   db 13,10,'Escolha X ou O: $'
msg_vez     db 13,10,'Vez do jogador: $'
msg_casa    db 13,10,'Escolha uma casa de 1 a 9: $'
msg_erro    db 13,10,'Opcao invalida!',13,10,'$'
msg_ocupada db 13,10,'Casa ocupada!',13,10,'$'
msg_cpu     db 13,10,'Vez do computador...',13,10,'$'
msg_vitoria db 13,10,'Vencedor: $'
msg_empate  db 13,10,'EMPATE!',13,10,'$'
msg_fim     db 13,10,'Pressione uma tecla para voltar.$'

; Elementos utilizados para desenhar o tabuleiro

barra db ' | $'
linha db 13,10,'---+---+---',13,10,'$'
pula  db 13,10,'$'

; Tabuleiro representado por um vetor de 9 posicoes

tabuleiro db '1','2','3','4','5','6','7','8','9'

; Variaveis de controle do jogo

modo          db 0
jogador_atual db 'X'
jogador_humano db 'X'
computador    db 'O'
jogadas       db 0
vencedor      db 0

; Combinacoes de posicoes que representam uma vitoria
; As posicoes comecam em zero

combinacoes db 0,1,2
            db 3,4,5
            db 6,7,8
            db 0,3,6
            db 1,4,7
            db 2,5,8
            db 0,4,8
            db 2,4,6

; ==================================================
; SEGMENTO DE CODIGO
; ==================================================

.code

main proc

    ; Inicializa o segmento de dados

    mov ax, @data
    mov ds, ax

; ==================================================
; MENU PRINCIPAL
; ==================================================

menu_principal:

    lea dx, menu
    call imprimir_texto

    ; Le a opcao digitada pelo usuario

    call ler_tecla

    ; Verifica a opcao escolhida

    cmp al, '0'
    je sair

    cmp al, '1'
    je modo_dois

    cmp al, '2'
    je modo_computador

    lea dx, msg_erro
    call imprimir_texto

    jmp menu_principal

; ==================================================
; MODO JOGADOR CONTRA JOGADOR
; ==================================================

modo_dois:

    mov modo, 1
    call reiniciar_tabuleiro

    jmp ciclo_jogo

; ==================================================
; MODO JOGADOR CONTRA COMPUTADOR
; ==================================================

modo_computador:

    mov modo, 2
    call reiniciar_tabuleiro

escolher_marca:

    ; Permite que o usuario escolha X ou O

    lea dx, msg_marca
    call imprimir_texto

    call ler_tecla

    ; Converte letras minusculas em maiusculas

    and al, 11011111b

    cmp al, 'X'
    je humano_x

    cmp al, 'O'
    je humano_o

    lea dx, msg_erro
    call imprimir_texto

    jmp escolher_marca

humano_x:

    mov jogador_humano, 'X'
    mov computador, 'O'

    jmp ciclo_jogo

humano_o:

    mov jogador_humano, 'O'
    mov computador, 'X'

; ==================================================
; CICLO PRINCIPAL DO JOGO
; ==================================================

ciclo_jogo:

    ; Exibe a situacao atual do tabuleiro

    call mostrar_tabuleiro

    ; Verifica se o modo escolhido utiliza computador

    cmp modo, 2
    jne turno_humano

    ; Verifica de quem e a vez

    mov al, jogador_atual
    cmp al, computador
    je turno_computador

turno_humano:

    call jogada_humana
    jmp verificar_resultado

turno_computador:

    call jogada_computador

; ==================================================
; VERIFICACAO DO RESULTADO
; ==================================================

verificar_resultado:

    ; Incrementa a quantidade de jogadas realizadas

    inc jogadas

    ; Verifica se existe um vencedor

    call verificar_vitoria

    cmp vencedor, 0
    jne anunciar_vitoria

    ; Se todas as casas estiverem ocupadas,
    ; sem vencedor, ocorre um empate

    cmp jogadas, 9
    je anunciar_empate

    ; Alterna entre os jogadores X e O

    call trocar_jogador

    jmp ciclo_jogo

; ==================================================
; RESULTADO: VITORIA
; ==================================================

anunciar_vitoria:

    call mostrar_tabuleiro

    lea dx, msg_vitoria
    call imprimir_texto

    mov dl, vencedor
    call imprimir_caractere

    jmp finalizar_jogo

; ==================================================
; RESULTADO: EMPATE
; ==================================================

anunciar_empate:

    call mostrar_tabuleiro

    lea dx, msg_empate
    call imprimir_texto

finalizar_jogo:

    lea dx, msg_fim
    call imprimir_texto

    call ler_tecla

    jmp menu_principal

; ==================================================
; ENCERRAMENTO DO PROGRAMA
; ==================================================

sair:

    ; Interrupcao do DOS para finalizar o programa

    mov ax, 4C00h
    int 21h

main endp

; ==================================================
; SUB-ROTINA: IMPRIMIR TEXTO
; ==================================================
; Recebe em DX o endereco de uma string terminada em $
; Utiliza a funcao 09h da interrupcao 21h do DOS
; ==================================================

imprimir_texto proc

    push ax

    mov ah, 09h
    int 21h

    pop ax
    ret

imprimir_texto endp

; ==================================================
; SUB-ROTINA: IMPRIMIR CARACTERE
; ==================================================
; Recebe em DL o caractere que sera exibido
; ==================================================

imprimir_caractere proc

    push ax

    mov ah, 02h
    int 21h

    pop ax
    ret

imprimir_caractere endp

; ==================================================
; SUB-ROTINA: LER TECLA
; ==================================================
; Retorna em AL o caractere digitado pelo usuario
; ==================================================

ler_tecla proc

    mov ah, 01h
    int 21h

    ret

ler_tecla endp

; ==================================================
; SUB-ROTINA: REINICIAR TABULEIRO
; ==================================================
; Restaura as nove posicoes do tabuleiro e reinicia
; as variaveis utilizadas no controle do jogo
; ==================================================

reiniciar_tabuleiro proc

    lea si, tabuleiro

    mov cx, 9
    mov al, '1'

reiniciar_loop:

    mov [si], al

    inc si
    inc al

    loop reiniciar_loop

    ; X sempre inicia a partida

    mov jogador_atual, 'X'
    mov jogadas, 0
    mov vencedor, 0

    ret

reiniciar_tabuleiro endp

; ==================================================
; SUB-ROTINA: MOSTRAR TABULEIRO
; ==================================================
; Exibe o vetor de nove posicoes no formato 3 x 3
; ==================================================

mostrar_tabuleiro proc

    lea dx, pula
    call imprimir_texto

    xor bx, bx
    mov cx, 3

mostrar_linha:

    mov dl, ' '
    call imprimir_caractere

    ; Primeira coluna

    mov dl, tabuleiro[bx]
    call imprimir_caractere

    lea dx, barra
    call imprimir_texto

    inc bx

    ; Segunda coluna

    mov dl, tabuleiro[bx]
    call imprimir_caractere

    lea dx, barra
    call imprimir_texto

    inc bx

    ; Terceira coluna

    mov dl, tabuleiro[bx]
    call imprimir_caractere

    inc bx

    ; Nao imprime separador depois da ultima linha

    cmp cx, 1
    je ultima_linha

    lea dx, linha
    call imprimir_texto

ultima_linha:

    loop mostrar_linha

    lea dx, pula
    call imprimir_texto

    ret

mostrar_tabuleiro endp

; ==================================================
; SUB-ROTINA: JOGADA HUMANA
; ==================================================
; Solicita uma posicao, verifica se ela e valida
; e registra a marca do jogador no tabuleiro
; ==================================================

jogada_humana proc

solicitar_jogada:

    lea dx, msg_vez
    call imprimir_texto

    mov dl, jogador_atual
    call imprimir_caractere

    lea dx, msg_casa
    call imprimir_texto

    call ler_tecla

    ; Verifica se o valor esta entre 1 e 9

    cmp al, '1'
    jb posicao_invalida

    cmp al, '9'
    ja posicao_invalida

    ; Converte o caractere ASCII em indice de 0 a 8

    sub al, '1'

    xor ah, ah
    mov bx, ax

    ; Verifica se a posicao ja esta ocupada

    cmp tabuleiro[bx], 'X'
    je casa_ocupada

    cmp tabuleiro[bx], 'O'
    je casa_ocupada

    ; Registra a jogada

    mov al, jogador_atual
    mov tabuleiro[bx], al

    ret

posicao_invalida:

    lea dx, msg_erro
    call imprimir_texto

    jmp solicitar_jogada

casa_ocupada:

    lea dx, msg_ocupada
    call imprimir_texto

    jmp solicitar_jogada

jogada_humana endp

; ==================================================
; SUB-ROTINA: JOGADA DO COMPUTADOR
; ==================================================
; Percorre o tabuleiro procurando uma casa livre.
; O computador utiliza a primeira posicao disponivel.
; ==================================================

jogada_computador proc

    lea dx, msg_cpu
    call imprimir_texto

    xor bx, bx

buscar_casa:

    cmp bx, 9
    jae fim_cpu

    ; Ignora casas que ja possuem X ou O

    cmp tabuleiro[bx], 'X'
    je proxima_casa

    cmp tabuleiro[bx], 'O'
    je proxima_casa

    ; Registra a marca do computador

    mov al, computador
    mov tabuleiro[bx], al

    ret

proxima_casa:

    inc bx
    jmp buscar_casa

fim_cpu:

    ret

jogada_computador endp

; ==================================================
; SUB-ROTINA: TROCAR JOGADOR
; ==================================================
; Alterna a marca do jogador atual entre X e O
; ==================================================

trocar_jogador proc

    cmp jogador_atual, 'X'
    je trocar_para_o

    mov jogador_atual, 'X'
    ret

trocar_para_o:

    mov jogador_atual, 'O'
    ret

trocar_jogador endp

; ==================================================
; SUB-ROTINA: VERIFICAR VITORIA
; ==================================================
; Analisa as oito combinacoes possiveis de vitoria:
;
;   - Tres linhas horizontais
;   - Tres colunas verticais
;   - Duas diagonais
;
; Caso exista uma combinacao de tres marcas iguais,
; a variavel vencedor recebe X ou O.
; ==================================================

verificar_vitoria proc

    mov vencedor, 0

    lea si, combinacoes

    mov cx, 8

verificar_combinacao:

    ; Obtem a primeira posicao da combinacao

    xor bx, bx
    mov bl, [si]

    mov al, tabuleiro[bx]

    ; Verifica se a primeira posicao possui X ou O

    cmp al, 'X'
    je comparar_posicoes

    cmp al, 'O'
    jne proxima_combinacao

comparar_posicoes:

    ; Compara a segunda posicao com a primeira

    xor bx, bx
    mov bl, [si+1]

    cmp al, tabuleiro[bx]
    jne proxima_combinacao

    ; Compara a terceira posicao com a primeira

    xor bx, bx
    mov bl, [si+2]

    cmp al, tabuleiro[bx]
    jne proxima_combinacao

    ; Tres marcas iguais representam uma vitoria

    mov vencedor, al

    ret

proxima_combinacao:

    ; Cada combinacao possui tres posicoes

    add si, 3

    loop verificar_combinacao

    ret

verificar_vitoria endp

; ==================================================
; FIM DO PROGRAMA
; ==================================================

end main
