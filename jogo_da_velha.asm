
; ==========================================================
;                 JOGO DA VELHA - ASSEMBLY 8086
; ==========================================================
; Universidade: PUC-Campinas
; Curso: Engenharia da Computacao
; Disciplina: Organizacao de Sistemas Computacionais
;
; Arquitetura: Intel 8086 - 16 bits
; Compilador: MASM 6.11
;
; Funcionalidades:
;   - Jogador contra jogador
;   - Jogador contra computador
;   - Dois niveis de dificuldade
;   - Escolha entre X e O
;   - Inteligencia de ataque e defesa
;   - Placar acumulado
;   - Validacao de entradas
;   - Verificacao de vitoria e empate
;   - Interface com cores
; ==========================================================

.8086
.model small
.stack 100h

.data

; ==========================================================
; MENSAGENS DA INTERFACE
; ==========================================================

titulo db 13,10
       db '+========================================+',13,10
       db '|         JOGO DA VELHA - 8086           |',13,10
       db '|            PUC-CAMPINAS                |',13,10
       db '+========================================+',13,10,'$'

menu db 13,10
     db '  1 - Jogador contra jogador',13,10
     db '  2 - Jogador contra computador',13,10
     db '  3 - Exibir placar',13,10
     db '  4 - Zerar placar',13,10
     db '  5 - Instrucoes',13,10
     db '  0 - Sair',13,10
     db 13,10,'  Escolha uma opcao: $'

menu_dificuldade db 13,10
                 db '===== DIFICULDADE =====',13,10
                 db '1 - Facil',13,10
                 db '2 - Dificil',13,10
                 db 'Escolha: $'

instrucoes db 13,10
           db '========== INSTRUCOES ==========',13,10
           db 13,10
           db '1. Escolha uma casa entre 1 e 9.',13,10
           db '2. Os jogadores alternam entre X e O.',13,10
           db '3. X sempre inicia a partida.',13,10
           db '4. Alinhe tres marcas para vencer.',13,10
           db '5. Casas ocupadas nao podem ser usadas.',13,10
           db '6. Nove casas sem vencedor: empate.',13,10
           db '7. Digite 0 para abandonar a partida.',13,10
           db 13,10,'$'

msg_marca db 13,10,'Escolha sua marca (X ou O): $'
msg_vez db 13,10,'Vez do jogador: $'
msg_casa db 13,10,'Escolha uma casa (1-9 ou 0 para sair): $'
msg_erro db 13,10,'Entrada invalida! Tente novamente.',13,10,'$'
msg_ocupada db 13,10,'Esta casa ja esta ocupada!',13,10,'$'
msg_cpu db 13,10,'Computador escolheu a casa: $'
msg_vitoria db 13,10,'PARABENS! Vencedor: $'
msg_empate db 13,10,'A partida terminou empatada!',13,10,'$'
msg_humano_ganhou db 13,10,'Voce venceu o computador!',13,10,'$'
msg_cpu_ganhou db 13,10,'O computador venceu!',13,10,'$'
msg_fim db 13,10,'Pressione qualquer tecla para continuar...$'
msg_zerado db 13,10,'Placar zerado com sucesso!',13,10,'$'
msg_saida db 13,10,'Obrigado por jogar!',13,10,'$'
msg_partida db 13,10,'========== PARTIDA ==========',13,10,'$'
msg_abandono db 13,10,'Partida encerrada sem pontuacao.',13,10,'$'

msg_placar db 13,10
           db '+==============================+',13,10
           db '|       PLACAR DA SESSAO       |',13,10
           db '+==============================+',13,10,'$'

msg_x db 'Vitorias de X: $'
msg_o db 13,10,'Vitorias de O: $'
msg_e db 13,10,'Empates:       $'
msg_total db 13,10,'Total de partidas: $'

msg_modo1 db 13,10,'Modo: Jogador contra jogador',13,10,'$'
msg_modo2 db 13,10,'Modo: Jogador contra computador',13,10,'$'
msg_facil db 'Dificuldade: Facil',13,10,'$'
msg_dificil db 'Dificuldade: Dificil',13,10,'$'

msg_movimentos db 13,10,'Jogadas realizadas: $'

barra db ' | $'
linha db 13,10,'---+---+---',13,10,'$'
pula db 13,10,'$'

; ==========================================================
; ESTRUTURAS DE DADOS
; ==========================================================

; Matriz 3x3 representada por nove bytes consecutivos.
;
; Indices:
;
;  0 | 1 | 2
; ---+---+---
;  3 | 4 | 5
; ---+---+---
;  6 | 7 | 8

tabuleiro db '1','2','3'
          db '4','5','6'
          db '7','8','9'

; Oito combinacoes possiveis de vitoria.
; Cada combinacao ocupa tres bytes.

combinacoes db 0,1,2
            db 3,4,5
            db 6,7,8
            db 0,3,6
            db 1,4,7
            db 2,5,8
            db 0,4,8
            db 2,4,6

; Prioridade estrategica:
; Centro, cantos e laterais.

preferencia db 4,0,2,6,8,1,3,5,7

; Variaveis de controle da partida.

modo db 0
dificuldade db 1
jogador_atual db 'X'
jogador_humano db 'X'
computador db 'O'

jogadas db 0
vencedor db 0
abandonou db 0

; Variaveis utilizadas nas simulacoes do computador.

marca_teste db 0
casa_original db 0

; Placar de 16 bits.
; Cada contador pode armazenar ate 65535.

placar_x dw 0
placar_o dw 0
placar_empates dw 0
total_partidas dw 0

; ==========================================================
; SEGMENTO DE CODIGO
; ==========================================================

.code

main proc

    ; Inicializa o segmento de dados.

    mov ax, @data
    mov ds, ax

; ==========================================================
; MENU PRINCIPAL
; ==========================================================

menu_principal:

    call limpar_tela

    lea dx, titulo
    call imprimir_texto

    lea dx, menu
    call imprimir_texto

    call ler_tecla

    cmp al, '0'
    jne testar_opcao1
    jmp sair

testar_opcao1:

    cmp al, '1'
    jne testar_opcao2
    jmp modo_dois

testar_opcao2:

    cmp al, '2'
    jne testar_opcao3
    jmp modo_computador

testar_opcao3:

    cmp al, '3'
    jne testar_opcao4
    jmp exibir_placar

testar_opcao4:

    cmp al, '4'
    jne testar_opcao5
    jmp zerar_placar

testar_opcao5:

    cmp al, '5'
    jne opcao_invalida
    jmp exibir_instrucoes

opcao_invalida:

    lea dx, msg_erro
    call imprimir_texto

    call pausar
    jmp menu_principal

; ==========================================================
; MODO JOGADOR CONTRA JOGADOR
; ==========================================================

modo_dois:

    mov modo, 1

    call reiniciar_tabuleiro

    jmp escolher_marca

; ==========================================================
; MODO JOGADOR CONTRA COMPUTADOR
; ==========================================================

modo_computador:

    mov modo, 2

    call reiniciar_tabuleiro

escolher_dificuldade:

    lea dx, menu_dificuldade
    call imprimir_texto

    call ler_tecla

    cmp al, '1'
    je nivel_facil

    cmp al, '2'
    je nivel_dificil

    lea dx, msg_erro
    call imprimir_texto

    jmp escolher_dificuldade

nivel_facil:

    mov dificuldade, 1
    jmp escolher_marca

nivel_dificil:

    mov dificuldade, 2

; ==========================================================
; ESCOLHA DA MARCA
; ==========================================================

escolher_marca:

    lea dx, msg_marca
    call imprimir_texto

    call ler_tecla

    ; Converte letras minusculas em maiusculas
    ; desligando o bit 5 do caractere ASCII.

    and al, 11011111b

    cmp al, 'X'
    je escolher_x

    cmp al, 'O'
    je escolher_o

    lea dx, msg_erro
    call imprimir_texto

    jmp escolher_marca

escolher_x:

    mov jogador_humano, 'X'
    mov computador, 'O'

    jmp ciclo_jogo

escolher_o:

    mov jogador_humano, 'O'
    mov computador, 'X'

; ==========================================================
; CICLO PRINCIPAL DA PARTIDA
; ==========================================================

ciclo_jogo:

    call limpar_tela

    lea dx, msg_partida
    call imprimir_texto

    call mostrar_modo

    call mostrar_tabuleiro

    lea dx, msg_movimentos
    call imprimir_texto

    xor ax, ax
    mov al, jogadas

    call imprimir_numero

    lea dx, pula
    call imprimir_texto

    ; Verifica se existe computador na partida.

    cmp modo, 2
    jne turno_humano

    ; Compara a marca atual com a marca do computador.

    mov al, jogador_atual
    cmp al, computador

    je turno_cpu

turno_humano:

    call jogada_humana

    cmp abandonou, 1
    jne verificar_resultado

    jmp partida_abandonada

turno_cpu:

    call jogada_computador

    ; Permite visualizar a escolha antes
    ; de atualizar a interface.

    call pausar

; ==========================================================
; VERIFICACAO DO RESULTADO
; ==========================================================

verificar_resultado:

    ; Somente jogadas validas incrementam o contador.

    inc jogadas

    call verificar_vitoria

    cmp vencedor, 0
    je verificar_empate

    jmp anunciar_vitoria

verificar_empate:

    cmp jogadas, 9
    jne continuar_jogo

    jmp anunciar_empate

continuar_jogo:

    call trocar_jogador

    jmp ciclo_jogo

; ==========================================================
; RESULTADO: VITORIA
; ==========================================================

anunciar_vitoria:

    call limpar_tela

    lea dx, msg_partida
    call imprimir_texto

    call mostrar_tabuleiro

    lea dx, msg_vitoria
    call imprimir_texto

    mov dl, vencedor
    call imprimir_caractere

    ; Atualiza o placar da marca vencedora.

    cmp vencedor, 'X'
    jne pontuar_o

    inc placar_x
    jmp pontuar_total

pontuar_o:

    inc placar_o

pontuar_total:

    inc total_partidas

    ; Mensagem especial no modo contra computador.

    cmp modo, 2
    jne finalizar_jogo

    mov al, vencedor

    cmp al, jogador_humano
    jne computador_venceu

    lea dx, msg_humano_ganhou
    call imprimir_texto

    jmp finalizar_jogo

computador_venceu:

    lea dx, msg_cpu_ganhou
    call imprimir_texto

    jmp finalizar_jogo

; ==========================================================
; RESULTADO: EMPATE
; ==========================================================

anunciar_empate:

    call limpar_tela

    call mostrar_tabuleiro

    lea dx, msg_empate
    call imprimir_texto

    inc placar_empates
    inc total_partidas

finalizar_jogo:

    call mostrar_placar

    call pausar

    jmp menu_principal

; ==========================================================
; ABANDONO DA PARTIDA
; ==========================================================

partida_abandonada:

    lea dx, msg_abandono
    call imprimir_texto

    call pausar

    jmp menu_principal

; ==========================================================
; OPCOES ADICIONAIS DO MENU
; ==========================================================

exibir_placar:

    call limpar_tela

    call mostrar_placar

    call pausar

    jmp menu_principal

zerar_placar:

    mov placar_x, 0
    mov placar_o, 0
    mov placar_empates, 0
    mov total_partidas, 0

    lea dx, msg_zerado
    call imprimir_texto

    call pausar

    jmp menu_principal

exibir_instrucoes:

    call limpar_tela

    lea dx, instrucoes
    call imprimir_texto

    call pausar

    jmp menu_principal

; ==========================================================
; ENCERRAMENTO DO PROGRAMA
; ==========================================================

sair:

    call limpar_tela

    lea dx, msg_saida
    call imprimir_texto

    ; Funcao 4Ch da interrupcao 21h:
    ; encerra o programa e retorna ao DOS.

    mov ax, 4C00h
    int 21h

main endp

; ==========================================================
; SUB-ROTINA: IMPRIMIR TEXTO
; ==========================================================
; Entrada: DX = endereco da mensagem.
; Utiliza a funcao 09h do DOS.
; A mensagem deve terminar com '$'.
; ==========================================================

imprimir_texto proc near

    push ax
    push bx
    push cx
    push dx
    push si

    mov ah, 09h
    int 21h

    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

imprimir_texto endp

; ==========================================================
; SUB-ROTINA: IMPRIMIR CARACTERE
; ==========================================================
; Entrada: DL = caractere ASCII.
; Utiliza a funcao 02h do DOS.
; ==========================================================

imprimir_caractere proc near

    push ax
    push bx
    push cx
    push dx
    push si

    mov ah, 02h
    int 21h

    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

imprimir_caractere endp

; ==========================================================
; SUB-ROTINA: LER TECLA
; ==========================================================
; Saida: AL = caractere digitado.
; Ignora Enter e teclas estendidas.
; Nao exige confirmacao com Enter.
; ==========================================================

ler_tecla proc near

ler_novamente:

    mov ah, 08h
    int 21h

    cmp al, 0
    jne verificar_enter

    ; Descarta o segundo byte de uma tecla estendida.

    mov ah, 08h
    int 21h

    jmp ler_novamente

verificar_enter:

    cmp al, 13
    je ler_novamente

    cmp al, 10
    je ler_novamente

    ; Exibe o caractere digitado.

    push dx

    mov dl, al
    call imprimir_caractere

    pop dx

    ret

ler_tecla endp

; ==========================================================
; SUB-ROTINA: PAUSAR
; ==========================================================

pausar proc near

    push ax
    push dx

    lea dx, msg_fim
    call imprimir_texto

    mov ah, 08h
    int 21h

    cmp al, 0
    jne fim_pausa

    mov ah, 08h
    int 21h

fim_pausa:

    pop dx
    pop ax

    ret

pausar endp

; ==========================================================
; SUB-ROTINA: LIMPAR TELA
; ==========================================================
; Utiliza a interrupcao 10h da BIOS.
; Configura o modo texto de 80 colunas por 25 linhas.
; Em seguida aplica fundo azul e texto branco.
; ==========================================================

limpar_tela proc near

    push ax
    push bx
    push cx
    push dx

    mov ax, 0003h
    int 10h

    ; Funcao 06h: limpa a area da tela.
    ; BH = atributo de cor.
    ; 1Fh = fundo azul e texto branco intenso.

    mov ax, 0600h
    mov bh, 1Fh

    mov cx, 0000h
    mov dx, 184Fh

    int 10h

    ; Posiciona o cursor no inicio da tela.

    mov ah, 02h
    mov bh, 0
    mov dx, 0000h

    int 10h

    pop dx
    pop cx
    pop bx
    pop ax

    ret

limpar_tela endp

; ==========================================================
; SUB-ROTINA: REINICIAR TABULEIRO
; ==========================================================
; Restaura os caracteres de 1 a 9 e as variaveis
; relacionadas a uma nova partida.
; ==========================================================

reiniciar_tabuleiro proc near

    push ax
    push cx
    push si

    lea si, tabuleiro

    mov cx, 9
    mov al, '1'

reiniciar_loop:

    mov [si], al

    inc si
    inc al

    loop reiniciar_loop

    mov jogador_atual, 'X'
    mov jogadas, 0
    mov vencedor, 0
    mov abandonou, 0

    pop si
    pop cx
    pop ax

    ret

reiniciar_tabuleiro endp

; ==========================================================
; SUB-ROTINA: MOSTRAR TABULEIRO
; ==========================================================
; Percorre a matriz utilizando BX como indice.
; CX controla a quantidade de linhas.
; ==========================================================

mostrar_tabuleiro proc near

    push ax
    push bx
    push cx
    push dx

    lea dx, pula
    call imprimir_texto

    xor bx, bx
    mov cx, 3

mostrar_linha:

    mov dl, ' '
    call imprimir_caractere

    ; Primeira coluna.

    mov dl, tabuleiro[bx]
    call imprimir_caractere

    lea dx, barra
    call imprimir_texto

    inc bx

    ; Segunda coluna.

    mov dl, tabuleiro[bx]
    call imprimir_caractere

    lea dx, barra
    call imprimir_texto

    inc bx

    ; Terceira coluna.

    mov dl, tabuleiro[bx]
    call imprimir_caractere

    inc bx

    ; Nao desenha separador depois da ultima linha.

    cmp cx, 1
    je ultima_linha

    lea dx, linha
    call imprimir_texto

ultima_linha:

    loop mostrar_linha

    lea dx, pula
    call imprimir_texto

    pop dx
    pop cx
    pop bx
    pop ax

    ret

mostrar_tabuleiro endp

; ==========================================================
; SUB-ROTINA: MOSTRAR MODO DE JOGO
; ==========================================================

mostrar_modo proc near

    push dx

    cmp modo, 2
    je mostrar_modo_cpu

    lea dx, msg_modo1
    call imprimir_texto

    jmp fim_mostrar_modo

mostrar_modo_cpu:

    lea dx, msg_modo2
    call imprimir_texto

    cmp dificuldade, 1
    jne mostrar_dificil

    lea dx, msg_facil
    call imprimir_texto

    jmp fim_mostrar_modo

mostrar_dificil:

    lea dx, msg_dificil
    call imprimir_texto

fim_mostrar_modo:

    pop dx

    ret

mostrar_modo endp

; ==========================================================
; SUB-ROTINA: JOGADA HUMANA
; ==========================================================
; Valida a entrada, converte ASCII para indice e
; verifica se a casa esta disponivel.
; ==========================================================

jogada_humana proc near

solicitar_jogada:

    lea dx, msg_vez
    call imprimir_texto

    mov dl, jogador_atual
    call imprimir_caractere

    lea dx, msg_casa
    call imprimir_texto

    call ler_tecla

    ; A tecla zero permite abandonar a partida.

    cmp al, '0'
    jne validar_posicao

    mov abandonou, 1

    ret

validar_posicao:

    ; A entrada deve estar entre '1' e '9'.

    cmp al, '1'
    jb posicao_invalida

    cmp al, '9'
    ja posicao_invalida

    ; Conversao ASCII para indice de 0 a 8.

    sub al, '1'

    xor ah, ah
    mov bx, ax

    ; Verifica se a casa ja esta ocupada.

    call verificar_casa_livre

    jc casa_ocupada

    ; Registra a marca do jogador.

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

; ==========================================================
; SUB-ROTINA: VERIFICAR CASA LIVRE
; ==========================================================
; Entrada: BX = indice da casa.
;
; Saida:
;   CF = 0: casa livre.
;   CF = 1: casa ocupada ou indice invalido.
;
; A Carry Flag e usada para retornar o resultado.
; ==========================================================

verificar_casa_livre proc near

    cmp bx, 9
    jae casa_nao_livre

    cmp tabuleiro[bx], 'X'
    je casa_nao_livre

    cmp tabuleiro[bx], 'O'
    je casa_nao_livre

    clc

    ret

casa_nao_livre:

    stc

    ret

verificar_casa_livre endp

; ==========================================================
; SUB-ROTINA: JOGADA DO COMPUTADOR
; ==========================================================
;
; Nivel facil:
;   Seleciona a primeira casa livre.
;
; Nivel dificil:
;   1. Procura uma jogada vencedora.
;   2. Bloqueia uma vitoria do adversario.
;   3. Prioriza o centro.
;   4. Prioriza os cantos.
;   5. Seleciona uma lateral disponivel.
;
; ==========================================================

jogada_computador proc near

    cmp dificuldade, 1
    jne estrategia_dificil

    jmp estrategia_facil

estrategia_dificil:

    ; ETAPA 1: tenta vencer.

    mov al, computador

    call procurar_vitoria

    jc tentar_bloqueio

    jmp registrar_jogada_cpu

tentar_bloqueio:

    ; ETAPA 2: simula a marca adversaria
    ; para identificar uma possivel derrota.

    mov al, jogador_humano

    call procurar_vitoria

    jc buscar_preferencia

    jmp registrar_jogada_cpu

buscar_preferencia:

    ; ETAPA 3: centro, cantos e laterais.

    lea si, preferencia
    mov cx, 9

loop_preferencia:

    xor bx, bx
    mov bl, [si]

    call verificar_casa_livre

    jnc registrar_jogada_cpu

    inc si

    loop loop_preferencia

    ret

; ==========================================================
; ESTRATEGIA DO NIVEL FACIL
; ==========================================================

estrategia_facil:

    xor bx, bx

buscar_facil:

    cmp bx, 9
    jae fim_jogada_cpu

    call verificar_casa_livre

    jnc registrar_jogada_cpu

    inc bx

    jmp buscar_facil

; ==========================================================
; REGISTRO DA JOGADA DO COMPUTADOR
; ==========================================================

registrar_jogada_cpu:

    mov al, computador

    mov tabuleiro[bx], al

    lea dx, msg_cpu
    call imprimir_texto

    ; Converte o indice da matriz
    ; novamente para caractere ASCII.

    mov dl, bl
    add dl, '1'

    call imprimir_caractere

    lea dx, pula
    call imprimir_texto

fim_jogada_cpu:

    ret

jogada_computador endp

; ==========================================================
; SUB-ROTINA: PROCURAR VITORIA
; ==========================================================
; Entrada:
;   AL = marca que sera simulada (X ou O).
;
; Saida:
;   CF = 0: encontrou jogada vencedora.
;   BX = indice da jogada encontrada.
;
;   CF = 1: nenhuma jogada vencedora.
;
; A sub-rotina simula uma jogada em cada casa livre,
; verifica o resultado e restaura o valor original.
; Assim, a simulacao nao altera o tabuleiro real.
; ==========================================================

procurar_vitoria proc near

    push ax
    push cx
    push dx
    push si

    mov marca_teste, al

    xor bx, bx

simular_casa:

    cmp bx, 9
    jae nenhuma_vitoria

    call verificar_casa_livre

    jc proxima_simulacao

    ; Salva o caractere original da casa.

    mov al, tabuleiro[bx]
    mov casa_original, al

    ; Realiza a jogada temporaria.

    mov al, marca_teste
    mov tabuleiro[bx], al

    ; Verifica se a simulacao resulta em vitoria.

    call verificar_vitoria

    ; Restaura a casa original.

    mov al, casa_original
    mov tabuleiro[bx], al

    ; Compara o vencedor com a marca simulada.

    mov al, marca_teste

    cmp vencedor, al

    ; Limpa o resultado temporario.

    mov vencedor, 0

    je encontrou_vitoria

proxima_simulacao:

    inc bx

    jmp simular_casa

encontrou_vitoria:

    pop si
    pop dx
    pop cx
    pop ax

    clc

    ret

nenhuma_vitoria:

    mov vencedor, 0

    pop si
    pop dx
    pop cx
    pop ax

    stc

    ret

procurar_vitoria endp

; ==========================================================
; SUB-ROTINA: TROCAR JOGADOR
; ==========================================================
; Alterna a marca entre X e O.
; ==========================================================

trocar_jogador proc near

    cmp jogador_atual, 'X'
    je trocar_para_o

    mov jogador_atual, 'X'

    ret

trocar_para_o:

    mov jogador_atual, 'O'

    ret

trocar_jogador endp

; ==========================================================
; SUB-ROTINA: VERIFICAR VITORIA
; ==========================================================
;
; Analisa todas as oito combinacoes de vitoria:
;
;   Horizontais: 3
;   Verticais:   3
;   Diagonais:   2
;
; Retorno:
;   vencedor = 'X', 'O' ou 0.
;
; Os registradores sao preservados na pilha.
; Isso permite chamar a sub-rotina durante
; a simulacao de jogadas do computador.
; ==========================================================

verificar_vitoria proc near

    push ax
    push bx
    push cx
    push dx
    push si

    mov vencedor, 0

    lea si, combinacoes

    mov cx, 8

verificar_combinacao:

    ; Obtem o primeiro indice da combinacao.

    xor bx, bx

    mov bl, [si]

    mov al, tabuleiro[bx]

    ; A primeira casa deve possuir X ou O.

    cmp al, 'X'
    je comparar_segunda

    cmp al, 'O'
    jne proxima_combinacao

comparar_segunda:

    ; Obtem a segunda casa.

    xor bx, bx

    mov bl, [si+1]

    cmp al, tabuleiro[bx]

    jne proxima_combinacao

    ; Obtem a terceira casa.

    xor bx, bx

    mov bl, [si+2]

    cmp al, tabuleiro[bx]

    jne proxima_combinacao

    ; Tres marcas iguais representam vitoria.

    mov vencedor, al

    jmp fim_verificacao

proxima_combinacao:

    ; Avanca tres bytes para a proxima combinacao.

    add si, 3

    loop verificar_combinacao

fim_verificacao:

    pop si
    pop dx
    pop cx
    pop bx
    pop ax

    ret

verificar_vitoria endp

; ==========================================================
; SUB-ROTINA: IMPRIMIR NUMERO DECIMAL
; ==========================================================
; Entrada: AX = numero inteiro sem sinal.
;
; O numero e dividido sucessivamente por 10.
; Os restos sao armazenados na pilha.
; Depois sao retirados na ordem inversa e
; convertidos para caracteres ASCII.
;
; Demonstra o funcionamento das instrucoes:
; DIV, PUSH, POP e LOOP.
; ==========================================================

imprimir_numero proc near

    push ax
    push bx
    push cx
    push dx

    mov bx, 10

    xor cx, cx

converter_decimal:

    xor dx, dx

    ; DX:AX / BX
    ; AX recebe o quociente.
    ; DX recebe o resto.

    div bx

    push dx

    inc cx

    cmp ax, 0

    jne converter_decimal

exibir_decimal:

    pop dx

    ; Converte o resto em caractere ASCII.

    add dl, '0'

    call imprimir_caractere

    loop exibir_decimal

    pop dx
    pop cx
    pop bx
    pop ax

    ret

imprimir_numero endp

; ==========================================================
; SUB-ROTINA: MOSTRAR PLACAR
; ==========================================================
; Exibe os contadores acumulados durante a sessao.
; ==========================================================

mostrar_placar proc near

    push ax
    push dx

    lea dx, msg_placar
    call imprimir_texto

    ; Vitorias de X.

    lea dx, msg_x
    call imprimir_texto

    mov ax, placar_x
    call imprimir_numero

    ; Vitorias de O.

    lea dx, msg_o
    call imprimir_texto

    mov ax, placar_o
    call imprimir_numero

    ; Empates.

    lea dx, msg_e
    call imprimir_texto

    mov ax, placar_empates
    call imprimir_numero

    ; Total de partidas finalizadas.

    lea dx, msg_total
    call imprimir_texto

    mov ax, total_partidas
    call imprimir_numero

    lea dx, pula
    call imprimir_texto

    pop dx
    pop ax

    ret

mostrar_placar endp

; ==========================================================
; FIM DO PROGRAMA
; ==========================================================

end main
