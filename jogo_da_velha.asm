.8086
.model small
.stack 100h

.data
ui_cab_0 db '                                                                            ',0
ui_cab_1 db '                                                                            ',0
ui_cab_2 db '                                                                            ',0
ui_cab_3 db 'J O G O  D A  V E L H A',0
ui_cab_4 db 'PUC-CAMPINAS  /  ASSEMBLY 8086',0
borda_menu db '+--------------------------------------------------+',0
interior_menu db '|                                                  |',0
op_dupla db '1   JOGADOR CONTRA JOGADOR',0
op_cpu db '2   JOGADOR CONTRA COMPUTADOR',0
op_placar db '3   EXIBIR PLACAR',0
op_zerar db '4   ZERAR PLACAR',0
op_instrucoes db '5   INSTRUCOES',0
op_sair db '0   SAIR',0
op_escolha db 'Escolha uma opcao:',0
borda_tabuleiro db '+-----------------------------------+',0
interior_tabuleiro db '|                                   |',0
borda_painel db '+----------------------------+',0
interior_painel db '|                            |',0
titulo_placar db 'PLACAR DA SESSAO',0
texto_pontos_x db 'Vitorias X:',0
texto_pontos_o db 'Vitorias O:',0
texto_empates db 'Empates:',0
texto_jogadas db 'Jogadas:',0
divisao_horizontal db '-----------+-----------+-----------',0
divisao_vertical db '|',0
texto_controles db '1-9: jogar   0: sair',0
; Linha e coluna de cada casa
linhas_casas db 9,9,9,13,13,13,17,17,17
colunas_casas db 12,24,36,12,24,36,12,24,36
ui_status db 'VEZ: ',0
ui_p1 db 'JOGADOR 1',0
ui_p2 db 'JOGADOR 2',0
ui_hum db 'VOCE',0
ui_cpu db 'COMPUTADOR',0
ui_vitoria db 'VITORIA: ',0
ui_empate db 'EMPATE!',0
ui_erro db 'Jogada invalida ou ocupada!',0
ui_revanche db 'Nova partida? S/N',0
ui_modo_t db 'MODO VIDEO TEXTO 80x25',0
msg_confirma db 13,10,'Zerar todos os pontos? (S/N): $'
ui_ocupada db 'Casa ocupada! Escolha outra.',0
ui_limpa_aviso db 70 dup(' '),0
ui_cpu_facil db 'CPU: FACIL',0
ui_cpu_dificil db 'CPU: DIFICIL',0
ui_dupla db 'DOIS JOGADORES',0
ui_x db 'X   X',0,'  X  ',0,'X   X',0
ui_o db ' OOO ',0,'O   O',0,' OOO ',0
ui_num db 6 dup(0)
ui_marca db 2 dup(0)

; MENSAGENS DA INTERFACE

titulo db 13,10
       db '====================================================',13,10
       db '              JOGO DA VELHA - 8086              ',13,10
       db '     Organizacao de Sistemas Computacionais     ',13,10
       db '====================================================',13,10,'$'

menu db 13,10
     db '+--------------------------------------------------+',13,10
     db '|                  MENU PRINCIPAL                  |',13,10
     db '+--------------------------------------------------+',13,10
     db '|  1 - Jogador x Jogador                           |',13,10
     db '|  2 - Jogador x Computador                        |',13,10
     db '|  3 - Exibir placar                               |',13,10
     db '|  4 - Zerar placar                                |',13,10
     db '|  5 - Instrucoes                                  |',13,10
     db '|  0 - Sair                                        |',13,10
     db '+--------------------------------------------------+',13,10
     db 13,10,'Escolha uma opcao: $'

menu_dificuldade db 13,10
                 db '+---------------- DIFICULDADE ----------------+',13,10
                 db '|  1 - Facil                                   |',13,10
                 db '|  2 - Dificil                                 |',13,10
                 db '+----------------------------------------------+',13,10
                 db 'Escolha: $'

instrucoes db 13,10
           db '================ INSTRUCOES ================',13,10
           db 13,10
           db '1. Escolha uma casa entre 1 e 9.',13,10
           db '2. X sempre comeca a partida.',13,10
           db '3. Alinhe tres marcas para vencer.',13,10
           db '4. Casa ocupada nao pode ser reutilizada.',13,10
           db '5. Se preencher tudo sem vencedor, eh empate.',13,10
           db '6. Digite 0 durante a jogada para abandonar.',13,10
           db 13,10,'$'

msg_marca_pvp db 13,10,'Jogador 1, escolha sua marca (X ou O): $'
msg_j1 db 'Jogador 1 - $'
msg_j2 db 'Jogador 2 - $'
msg_voce db 'Voce - $'
msg_cpu_vez db 'Computador - $'
msg_repetir db 13,10,'Nova partida com as mesmas opcoes? (S/N): $'
msg_marca db 13,10,'Escolha sua marca (X ou O): $'
msg_vez db 13,10,'Vez do jogador: $'
msg_casa db 13,10,'Escolha uma casa (1-9 ou 0 para sair): $'
msg_erro db 13,10,'Entrada invalida! Tente novamente.',13,10,'$'
msg_ocupada db 13,10,'Esta casa ja esta ocupada!',13,10,'$'
msg_cpu db 13,10,'Computador escolheu a casa: $'
msg_linha_vitoria db 13,10,'Casas da vitoria: $'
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

; ESTRUTURAS DE DADOS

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
linha_vitoria dw 0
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

; SEGMENTO DE CODIGO

.code

main proc

    ; Inicializa o segmento de dados.
    mov ax, @data
    mov ds, ax

; MENU PRINCIPAL

menu_principal:
    call ui_menu
    call ler_menu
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
    call ui_mostrar_erro
    call ler_menu
    jmp menu_principal

; MODO JOGADOR CONTRA JOGADOR

modo_dois:
    call limpar_tela
    mov modo, 1
    call reiniciar_tabuleiro
    jmp escolher_marca

; MODO JOGADOR CONTRA COMPUTADOR

modo_computador:
    call limpar_tela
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

; ESCOLHA DA MARCA

escolher_marca:
    lea dx, msg_marca
    cmp modo, 1
    jne mostrar_escolha_marca
    lea dx, msg_marca_pvp
mostrar_escolha_marca:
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

; CICLO PRINCIPAL DA PARTIDA

ciclo_jogo:
    call ui_partida

decidir_turno:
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

; VERIFICACAO DO RESULTADO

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

; RESULTADO: VITORIA

anunciar_vitoria:
    cmp vencedor, 'X'
    jne pontuar_o
    inc placar_x
    jmp pontuar_total
pontuar_o:
    inc placar_o
pontuar_total:
    inc total_partidas
    jmp finalizar_jogo
anunciar_empate:
    inc placar_empates
    inc total_partidas
finalizar_jogo:
    call ui_partida
    lea si, ui_revanche
    mov dx, 1605h
    mov bl, 0Eh
    call ui_texto
perguntar_revanche:
    call ler_menu
    and al, 11011111b
    cmp al, 'N'
    jne verificar_revanche
    jmp menu_principal
verificar_revanche:
    cmp al, 'S'
    jne revanche_invalida
    call reiniciar_tabuleiro
    jmp ciclo_jogo
revanche_invalida:
    call ui_mostrar_erro
    jmp perguntar_revanche

; ABANDONO DA PARTIDA

partida_abandonada:
    call limpar_tela
    lea dx, msg_abandono
    call imprimir_texto
    call pausar
    jmp menu_principal

; OPCOES ADICIONAIS DO MENU

exibir_placar:
    call limpar_tela
    call mostrar_placar
    call pausar
    jmp menu_principal

zerar_placar:
    call limpar_tela
    lea dx, msg_confirma
    call imprimir_texto
    call ler_menu
    and al, 11011111b
    cmp al, 'S'
    je confirmar_zerar
    jmp menu_principal
confirmar_zerar:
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

; ENCERRAMENTO DO PROGRAMA

sair:
    call limpar_tela
    lea dx, msg_saida
    call imprimir_texto

    ; Funcao 4Ch da interrupcao 21h:
    ; encerra o programa e retorna ao DOS.
    mov ax, 4C00h
    int 21h

main endp

; Imprimir texto
; Entrada: DX = endereco da mensagem.
; Utiliza a funcao 09h do DOS.
; A mensagem deve terminar com '$'.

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

; Imprimir caractere
; Entrada: DL = caractere ASCII.
; Utiliza a funcao 02h do DOS.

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

; Ler tecla
; Saida: AL = caractere digitado.
; Ignora Enter e teclas estendidas.
; Nao exige confirmacao com Enter.

ler_tecla proc near

ler_novamente:

    ; BIOS retorna ASCII em AL e codigo de varredura em AH.
    ; Teclas especiais retornam AL=0 e nao exigem segunda leitura.
    xor ah, ah
    int 16h
    cmp al, 0
    je ler_novamente
    cmp al, 0E0h
    je ler_novamente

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

; Pausar

pausar proc near
    push ax
    push dx
    lea dx, msg_fim
    call imprimir_texto
    xor ah, ah
    int 16h

fim_pausa:
    pop dx
    pop ax
    ret

pausar endp

; Limpar tela
; Utiliza a interrupcao 10h da BIOS.
; Configura o modo texto de 80 colunas por 25 linhas.
; Em seguida aplica fundo preto e texto cinza.

limpar_tela proc near
    push ax
    push bx
    push cx
    push dx
    mov ax, 0003h
    int 10h

    ; Funcao 06h: limpa a area da tela.
    ; BH = atributo de cor.
    ; 07h = fundo preto e texto cinza.
    mov ax, 0600h
    mov bh, 07h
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

; Reiniciar tabuleiro
; Restaura os caracteres de 1 a 9 e as variaveis
; relacionadas a uma nova partida.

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
    mov linha_vitoria, 0
    mov abandonou, 0
    pop si
    pop cx
    pop ax
    ret

reiniciar_tabuleiro endp

; Mostrar tabuleiro
; Percorre a matriz utilizando BX como indice.
; CX controla a quantidade de linhas.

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

; Mostrar modo de jogo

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

; Mostrar identidade
; Entrada: AL = marca X ou O. Preserva DX e AL.
; No modo de dois jogadores, jogador_humano guarda a marca
; escolhida pelo jogador 1. X continua iniciando a partida.
mostrar_identidade proc near
    push dx
    cmp modo, 2
    je identidade_cpu
    lea dx, msg_j1
    cmp al, jogador_humano
    je imprimir_identidade
    lea dx, msg_j2
    jmp imprimir_identidade
identidade_cpu:
    lea dx, msg_voce
    cmp al, jogador_humano
    je imprimir_identidade
    lea dx, msg_cpu_vez
imprimir_identidade:
    call imprimir_texto
    pop dx
    ret
mostrar_identidade endp

; Jogada humana
; Valida a entrada, converte ASCII para indice e
; verifica se a casa esta disponivel.

jogada_humana proc near

solicitar_jogada:
    call ler_menu

interpretar_jogada:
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
    call ui_mostrar_erro
    jmp solicitar_jogada

casa_ocupada:
    lea si, ui_ocupada
    call ui_aviso
    jmp solicitar_jogada

jogada_humana endp

; Verificar casa livre
; Entrada: BX = indice da casa.
;
; Saida:
;   CF = 0: casa livre.
;   CF = 1: casa ocupada ou indice invalido.
;
; A Carry Flag e usada para retornar o resultado.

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

; Jogada do computador
;
; Nivel facil:
;   Seleciona uma casa livre a partir de um indice baseado no relogio.
;
; Nivel dificil:
;   1. Procura uma jogada vencedora.
;   2. Bloqueia uma vitoria do adversario.
;   3. Prioriza o centro.
;   4. Prioriza os cantos.
;   5. Seleciona uma lateral disponivel.
;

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

; ESTRATEGIA DO NIVEL FACIL

estrategia_facil:

    ; BIOS 1Ah/00h: CX:DX contem os pulsos do relogio.
    ; O resto da divisao por 9 produz um indice entre 0 e 8.
    xor ah, ah
    int 1Ah
    mov ax, dx
    xor dx, dx
    mov bx, 9
    div bx
    mov bx, dx
    mov cx, 9

buscar_facil:
    call verificar_casa_livre
    jnc registrar_jogada_cpu
    inc bx
    cmp bx, 9
    jb continuar_busca_facil
    xor bx, bx

continuar_busca_facil:
    loop buscar_facil
    jmp fim_jogada_cpu

; REGISTRO DA JOGADA DO COMPUTADOR

registrar_jogada_cpu:
    mov al, computador
    mov tabuleiro[bx], al
fim_jogada_cpu:
    ret

jogada_computador endp

; Procurar vitoria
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
    mov linha_vitoria, 0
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
    mov linha_vitoria, 0
    pop si
    pop dx
    pop cx
    pop ax

    stc
    ret

procurar_vitoria endp

; Trocar jogador
; Alterna a marca entre X e O.

trocar_jogador proc near
    cmp jogador_atual, 'X'
    je trocar_para_o
    mov jogador_atual, 'X'
    ret

trocar_para_o:
    mov jogador_atual, 'O'
    ret

trocar_jogador endp

; Verificar vitoria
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

verificar_vitoria proc near
    push ax
    push bx
    push cx
    push dx
    push si
    mov vencedor, 0
    mov linha_vitoria, 0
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
    mov linha_vitoria, si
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

; Imprimir numero decimal
; Entrada: AX = numero inteiro sem sinal.
;
; O numero e dividido sucessivamente por 10.
; Os restos sao armazenados na pilha.
; Depois sao retirados na ordem inversa e
; convertidos para caracteres ASCII.
;
; Demonstra o funcionamento das instrucoes:
; DIV, PUSH, POP e LOOP.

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

; Mostrar placar
; Exibe os contadores acumulados durante a sessao.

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

; LEITURA DO TECLADO PELA BIOS
; AL retorna o caractere ASCII; ignora teclas estendidas e Enter.
ler_menu proc near
    xor ah, ah
    int 16h
    cmp al, 0
    je ler_menu
    cmp al, 13
    je ler_menu
    ret
ler_menu endp

; Interface modo texto: cada palavra em B800h guarda ASCII e atributo.
; DX = linha/coluna, BL = atributo, DS:SI = texto terminado em zero.
ui_texto proc near
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push es
    pushf
    cld
    cmp dh, 25
    jae ui_texto_fim
    cmp dl, 80
    jae ui_texto_fim
    xor ax, ax
    mov al, dh
    mov cl, 80
    mul cl
    xor dh, dh
    add ax, dx
    shl ax, 1
    mov di, ax
    mov ax, 0B800h
    mov es, ax
    mov ah, bl
    mov cx, 80
    sub cx, dx
ui_texto_loop:
    lodsb
    or al, al
    jz ui_texto_fim
    stosw
    loop ui_texto_loop
ui_texto_fim:
    popf
    pop es
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
ui_texto endp

ui_cab proc near
    call limpar_tela
    lea si, ui_cab_0
    mov dx, 0102h
    mov bl, 01Fh
    call ui_texto
    lea si, ui_cab_1
    mov dx, 0202h
    mov bl, 01Fh
    call ui_texto
    lea si, ui_cab_2
    mov dx, 0302h
    mov bl, 01Fh
    call ui_texto
    lea si, ui_cab_3
    mov dx, 021Bh
    mov bl, 01Fh
    call ui_texto
    lea si, ui_cab_4
    mov dx, 0417h
    mov bl, 00Bh
    call ui_texto
    ret
ui_cab endp
ui_menu proc near
    call ui_cab
    lea si, borda_menu
    mov dh, 6
    mov dl, 14
    mov bl, 0Bh
    call ui_texto
    lea si, interior_menu
    mov dh, 7
    mov cx, 13
linha_6_14:
    call ui_texto
    inc dh
    loop linha_6_14
    lea si, borda_menu
    mov dh, 20
    mov dl, 14
    mov bl, 0Bh
    call ui_texto
    lea si, op_dupla
    mov dh, 7
    mov dl, 19
    mov bl, 0Fh
    call ui_texto
    lea si, op_cpu
    mov dh, 9
    mov dl, 19
    mov bl, 0Fh
    call ui_texto
    lea si, op_placar
    mov dh, 11
    mov dl, 19
    mov bl, 0Fh
    call ui_texto
    lea si, op_zerar
    mov dh, 13
    mov dl, 19
    mov bl, 0Fh
    call ui_texto
    lea si, op_instrucoes
    mov dh, 15
    mov dl, 19
    mov bl, 0Fh
    call ui_texto
    lea si, op_sair
    mov dh, 17
    mov dl, 19
    mov bl, 0Fh
    call ui_texto
    lea si, op_escolha
    mov dh, 22
    mov dl, 16
    mov bl, 0Eh
    call ui_texto
    lea si, ui_modo_t
    mov dh, 21
    mov dl, 15
    mov bl, 0Bh
    call ui_texto
    ; Cursor abaixo do menu para telas de configuracao.
    mov ah, 02h
    xor bh, bh
    mov dx, 1700h
    int 10h
    ret
ui_menu endp

; Converte AX sem sinal em string decimal com a pilha.
ui_decimal proc near
    push ax
    push bx
    push cx
    push dx
    push si
    mov bx, 10
    xor cx, cx
ui_div:
    xor dx, dx
    div bx
    push dx
    inc cx
    or ax, ax
    jnz ui_div
    lea si, ui_num
ui_dig:
    pop dx
    add dl, '0'
    mov [si], dl
    inc si
    loop ui_dig
    mov byte ptr [si], 0
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
ui_decimal endp

ui_partida proc near
    call ui_cab
    lea si, borda_tabuleiro
    mov dh, 6
    mov dl, 5
    mov bl, 0Bh
    call ui_texto
    lea si, interior_tabuleiro
    mov dh, 7
    mov cx, 13
linha_6_5:
    call ui_texto
    inc dh
    loop linha_6_5
    lea si, borda_tabuleiro
    mov dh, 20
    mov dl, 5
    mov bl, 0Bh
    call ui_texto
    lea si, borda_painel
    mov dh, 6
    mov dl, 45
    mov bl, 0Bh
    call ui_texto
    lea si, interior_painel
    mov dh, 7
    mov cx, 7
linha_6_45:
    call ui_texto
    inc dh
    loop linha_6_45
    lea si, borda_painel
    mov dh, 14
    mov dl, 45
    mov bl, 0Bh
    call ui_texto
    lea si, borda_painel
    mov dh, 16
    mov dl, 45
    mov bl, 0Bh
    call ui_texto
    lea si, interior_painel
    mov dh, 17
    mov cx, 3
linha_16_45:
    call ui_texto
    inc dh
    loop linha_16_45
    lea si, borda_painel
    mov dh, 20
    mov dl, 45
    mov bl, 0Bh
    call ui_texto
    lea si, titulo_placar
    mov dh, 7
    mov dl, 49
    mov bl, 0Bh
    call ui_texto
    lea si, texto_pontos_x
    mov dh, 9
    mov dl, 48
    mov bl, 0Ch
    call ui_texto
    lea si, texto_pontos_o
    mov dh, 10
    mov dl, 48
    mov bl, 0Ah
    call ui_texto
    lea si, texto_empates
    mov dh, 11
    mov dl, 48
    mov bl, 0Fh
    call ui_texto
    lea si, texto_jogadas
    mov dh, 12
    mov dl, 48
    mov bl, 0Fh
    call ui_texto
    lea si, divisao_horizontal
    mov dh, 11
    mov dl, 7
    mov bl, 0Bh
    call ui_texto
    lea si, divisao_horizontal
    mov dh, 15
    mov dl, 7
    mov bl, 0Bh
    call ui_texto
    ; Linhas verticais entre as casas do tabuleiro.
    lea si, divisao_vertical
    mov bl, 0Bh
    mov dh, 8
    mov cx, 11
linha_grade:
    cmp dh, 11
    je proxima_linha_grade
    cmp dh, 15
    je proxima_linha_grade
    mov dl, 18
    call ui_texto
    mov dl, 30
    call ui_texto
proxima_linha_grade:
    inc dh
    loop linha_grade
    lea si, texto_controles
    mov dh, 19
    mov dl, 48
    mov bl, 07h
    call ui_texto
    lea si, ui_dupla
    cmp modo, 2
    jne ui_exibe_modo
    lea si, ui_cpu_facil
    cmp dificuldade, 1
    je ui_exibe_modo
    lea si, ui_cpu_dificil
ui_exibe_modo:
    mov dx, 0E30h
    mov bl, 0Bh
    call ui_texto
    xor di, di
ui_casas:
    mov al, tabuleiro[di]
    mov ui_marca, al
    mov dh, linhas_casas[di]
    mov dl, colunas_casas[di]
    mov bl, 08h
    cmp al, 'X'
    jne ui_casa_o
    mov bl, 0Ch
    jmp ui_casa_cor
ui_casa_o:
    cmp al, 'O'
    jne ui_casa_cor
    mov bl, 0Ah
ui_casa_cor:
    cmp vencedor, 0
    je ui_casa_print
    mov si, linha_vitoria
    mov ax, di
    cmp al, [si]
    je ui_casa_win
    cmp al, [si+1]
    je ui_casa_win
    cmp al, [si+2]
    jne ui_casa_print
ui_casa_win:
    mov bl, 2Fh
ui_casa_print:
    cmp ui_marca, 'X'
    je ui_desenha_x
    cmp ui_marca, 'O'
    je ui_desenha_o
    lea si, ui_marca
    call ui_texto
    jmp ui_casa_avanca
ui_desenha_x:
    lea si, ui_x
    jmp ui_simbolo
ui_desenha_o:
    lea si, ui_o
ui_simbolo:
    sub dl, 2
    dec dh
    call ui_texto
    add si, 6
    inc dh
    call ui_texto
    add si, 6
    inc dh
    call ui_texto
ui_casa_avanca:
    inc di
    cmp di, 9
    jae ui_casas_fim
    jmp ui_casas
ui_casas_fim:
    mov ax, placar_x
    mov dx, 093Eh
    mov bl, 0Ch
    call ui_valor
    mov ax, placar_o
    mov dx, 0A3Eh
    mov bl, 0Ah
    call ui_valor
    mov ax, placar_empates
    mov dx, 0B3Eh
    mov bl, 0Fh
    call ui_valor
    xor ax, ax
    mov al, jogadas
    mov dx, 0C3Eh
    call ui_valor
    mov al, vencedor
    or al, al
    jnz ui_tem_vitoria
    cmp jogadas, 9
    je ui_tem_empate
    lea si, ui_status
    mov dx, 1130h
    mov bl, 0Eh
    call ui_texto
    mov al, jogador_atual
    mov ui_marca, al
    lea si, ui_marca
    mov dx, 1136h
    call ui_texto
    lea si, ui_p1
    cmp modo, 2
    je ui_ident_cpu
    cmp al, jogador_humano
    je ui_ident_print
    lea si, ui_p2
    jmp ui_ident_print
ui_ident_cpu:
    lea si, ui_hum
    cmp al, jogador_humano
    je ui_ident_print
    lea si, ui_cpu
ui_ident_print:
    mov dx, 1230h
    call ui_texto
    ret
ui_tem_vitoria:
    lea si, ui_vitoria
    mov dx, 1130h
    mov bl, 0Eh
    call ui_texto
    mov al, vencedor
    mov ui_marca, al
    lea si, ui_marca
    mov dx, 113Ah
    call ui_texto
    ret
ui_tem_empate:
    lea si, ui_empate
    mov dx, 1130h
    mov bl, 0Eh
    call ui_texto
    ret
ui_partida endp
ui_valor proc near
    call ui_decimal
    lea si, ui_num
    call ui_texto
    ret
ui_valor endp
ui_mostrar_erro proc near
    lea si, ui_erro
    call ui_aviso
    ret
ui_mostrar_erro endp

; Limpa a mensagem anterior para nao deixar caracteres residuais.
ui_aviso proc near
    push si
    lea si, ui_limpa_aviso
    mov dx, 1805h
    mov bl, 07h
    call ui_texto
    pop si
    mov bl, 0Ch
    call ui_texto
    ret
ui_aviso endp


end main
