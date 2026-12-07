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
;   - Revanche e identificacao dos jogadores
;   - Exibicao das casas vencedoras
; ==========================================================

.8086
.model small
.stack 100h

.data
ui_cab_0 db '                                                                            ',0
ui_cab_1 db '                                                                            ',0
ui_cab_2 db '                                                                            ',0
ui_cab_3 db 'J O G O  D A  V E L H A',0
ui_cab_4 db 'PUC-CAMPINAS  /  ASSEMBLY 8086',0
ui_menu_0 db '+--------------------------------------------------+',0
ui_menu_1 db '|                                                  |',0
ui_menu_2 db '|                                                  |',0
ui_menu_3 db '|                                                  |',0
ui_menu_4 db '|                                                  |',0
ui_menu_5 db '|                                                  |',0
ui_menu_6 db '|                                                  |',0
ui_menu_7 db '|                                                  |',0
ui_menu_8 db '|                                                  |',0
ui_menu_9 db '|                                                  |',0
ui_menu_10 db '|                                                  |',0
ui_menu_11 db '|                                                  |',0
ui_menu_12 db '|                                                  |',0
ui_menu_13 db '|                                                  |',0
ui_menu_14 db '+--------------------------------------------------+',0
ui_menu_15 db '1   JOGADOR CONTRA JOGADOR',0
ui_menu_16 db '2   JOGADOR CONTRA COMPUTADOR',0
ui_menu_17 db '3   EXIBIR PLACAR',0
ui_menu_18 db '4   ZERAR PLACAR',0
ui_menu_19 db '5   INSTRUCOES',0
ui_menu_21 db '0   SAIR',0
ui_menu_22 db 'Escolha uma opcao:',0
ui_jogo_0 db '+-----------------------------------+',0
ui_jogo_1 db '|                                   |',0
ui_jogo_2 db '|                                   |',0
ui_jogo_3 db '|                                   |',0
ui_jogo_4 db '|                                   |',0
ui_jogo_5 db '|                                   |',0
ui_jogo_6 db '|                                   |',0
ui_jogo_7 db '|                                   |',0
ui_jogo_8 db '|                                   |',0
ui_jogo_9 db '|                                   |',0
ui_jogo_10 db '|                                   |',0
ui_jogo_11 db '|                                   |',0
ui_jogo_12 db '|                                   |',0
ui_jogo_13 db '|                                   |',0
ui_jogo_14 db '+-----------------------------------+',0
ui_jogo_15 db '+----------------------------+',0
ui_jogo_16 db '|                            |',0
ui_jogo_17 db '|                            |',0
ui_jogo_18 db '|                            |',0
ui_jogo_19 db '|                            |',0
ui_jogo_20 db '|                            |',0
ui_jogo_21 db '|                            |',0
ui_jogo_22 db '|                            |',0
ui_jogo_23 db '+----------------------------+',0
ui_jogo_24 db '+----------------------------+',0
ui_jogo_25 db '|                            |',0
ui_jogo_26 db '|                            |',0
ui_jogo_27 db '|                            |',0
ui_jogo_28 db '+----------------------------+',0
ui_jogo_29 db 'PLACAR DA SESSAO',0
ui_jogo_30 db 'Vitorias X:',0
ui_jogo_31 db 'Vitorias O:',0
ui_jogo_32 db 'Empates:',0
ui_jogo_33 db 'Jogadas:',0
ui_jogo_34 db '-----------+-----------+-----------',0
ui_jogo_35 db '-----------+-----------+-----------',0
ui_jogo_36 db '|',0
ui_jogo_37 db '|',0
ui_jogo_38 db '|',0
ui_jogo_39 db '|',0
ui_jogo_40 db '|',0
ui_jogo_41 db '|',0
ui_jogo_42 db '|',0
ui_jogo_43 db '|',0
ui_jogo_44 db '|',0
ui_jogo_45 db '|',0
ui_jogo_46 db '|',0
ui_jogo_47 db '|',0
ui_jogo_48 db '|',0
ui_jogo_49 db '|',0
ui_jogo_50 db '|',0
ui_jogo_51 db '|',0
ui_jogo_52 db '|',0
ui_jogo_53 db '|',0
ui_jogo_54 db '1-9: jogar   0: sair',0
ui_jogo_55 db 'OSC  /  MODO VIDEO TEXTO 80x25',0
ui_pos dw 090Ch,0918h,0924h,0D0Ch,0D18h,0D24h,110Ch,1118h,1124h
ui_status db 'VEZ: ',0
ui_p1 db 'JOGADOR 1',0
ui_p2 db 'JOGADOR 2',0
ui_hum db 'VOCE',0
ui_cpu db 'COMPUTADOR',0
ui_vitoria db 'VITORIA: ',0
ui_empate db 'EMPATE!',0
ui_erro db 'Jogada invalida ou ocupada!',0
ui_revanche db 'Nova partida? S/N',0
ui_modo_t db 'Modo atual: TEXTO',0
ui_modo_g db 'Modo atual: GRAFICO CGA',0
ui_x db 'X   X',0,'  X  ',0,'X   X',0
ui_o db ' OOO ',0,'O   O',0,' OOO ',0
ui_num db 6 dup(0)
ui_marca db 2 dup(0)

; ==========================================================
; MENSAGENS DA INTERFACE
; ==========================================================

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

video_grafico db 0
graf_x dw 0
graf_y dw 0
graf_cor db 15
; Fonte bitmap ASCII 32 a 126, oito bytes por caractere.
graf_fonte label byte
    db 0,0,0,0,0,0,0,0 ; ASCII 32
    db 16,16,16,16,16,0,16,0 ; ASCII 33
    db 40,40,0,0,0,0,0,0 ; ASCII 34
    db 24,40,124,40,124,48,80,0 ; ASCII 35
    db 8,30,40,56,14,10,60,8 ; ASCII 36
    db 112,80,116,24,60,20,28,0 ; ASCII 37
    db 28,16,16,24,44,40,28,0 ; ASCII 38
    db 16,16,0,0,0,0,0,0 ; ASCII 39
    db 16,16,16,16,16,16,8,0 ; ASCII 40
    db 16,8,8,8,8,16,16,0 ; ASCII 41
    db 84,56,56,84,0,0,0,0 ; ASCII 42
    db 0,0,16,16,124,16,16,0 ; ASCII 43
    db 0,0,0,0,0,0,16,16 ; ASCII 44
    db 0,0,0,0,24,0,0,0 ; ASCII 45
    db 0,0,0,0,0,0,16,0 ; ASCII 46
    db 8,16,16,48,32,32,64,0 ; ASCII 47
    db 24,36,36,44,36,36,24,0 ; ASCII 48
    db 24,8,8,8,8,8,28,0 ; ASCII 49
    db 24,36,4,12,24,48,60,0 ; ASCII 50
    db 24,36,4,24,4,4,56,0 ; ASCII 51
    db 8,8,24,24,40,60,8,0 ; ASCII 52
    db 60,32,32,56,4,4,56,0 ; ASCII 53
    db 28,48,32,60,36,36,24,0 ; ASCII 54
    db 60,4,8,8,8,24,16,0 ; ASCII 55
    db 24,36,36,24,36,36,24,0 ; ASCII 56
    db 24,36,36,60,4,12,56,0 ; ASCII 57
    db 0,0,16,0,0,0,16,0 ; ASCII 58
    db 0,0,16,0,0,0,16,16 ; ASCII 59
    db 0,0,2,28,56,6,0,0 ; ASCII 60
    db 0,0,0,124,0,124,0,0 ; ASCII 61
    db 0,0,32,28,14,48,0,0 ; ASCII 62
    db 60,4,8,16,16,0,16,0 ; ASCII 63
    db 0,24,36,44,44,44,48,24 ; ASCII 64
    db 24,24,24,36,36,60,36,0 ; ASCII 65
    db 56,36,36,56,36,36,60,0 ; ASCII 66
    db 28,32,32,32,32,32,28,0 ; ASCII 67
    db 56,36,36,36,36,36,56,0 ; ASCII 68
    db 60,32,32,60,32,32,60,0 ; ASCII 69
    db 60,32,32,60,32,32,32,0 ; ASCII 70
    db 28,32,32,44,36,36,28,0 ; ASCII 71
    db 36,36,36,60,36,36,36,0 ; ASCII 72
    db 56,16,16,16,16,16,56,0 ; ASCII 73
    db 28,4,4,4,4,4,60,0 ; ASCII 74
    db 36,40,48,48,40,40,36,0 ; ASCII 75
    db 32,32,32,32,32,32,60,0 ; ASCII 76
    db 36,60,60,60,60,36,36,0 ; ASCII 77
    db 36,52,52,44,44,44,36,0 ; ASCII 78
    db 24,36,36,36,36,36,24,0 ; ASCII 79
    db 56,36,36,56,32,32,32,0 ; ASCII 80
    db 24,36,36,36,36,36,24,4 ; ASCII 81
    db 56,36,36,56,44,36,34,0 ; ASCII 82
    db 24,36,32,28,4,36,24,0 ; ASCII 83
    db 124,16,16,16,16,16,16,0 ; ASCII 84
    db 36,36,36,36,36,36,24,0 ; ASCII 85
    db 36,36,24,24,24,24,24,0 ; ASCII 86
    db 68,68,84,108,40,40,40,0 ; ASCII 87
    db 36,36,24,24,24,36,36,0 ; ASCII 88
    db 68,40,40,16,16,16,16,0 ; ASCII 89
    db 60,4,8,8,16,32,60,0 ; ASCII 90
    db 16,16,16,16,16,16,24,0 ; ASCII 91
    db 64,32,32,48,16,16,8,0 ; ASCII 92
    db 8,8,8,8,8,8,24,0 ; ASCII 93
    db 16,104,0,0,0,0,0,0 ; ASCII 94
    db 0,0,0,0,0,0,0,0 ; ASCII 95
    db 16,0,0,0,0,0,0,0 ; ASCII 96
    db 0,0,56,4,60,36,60,0 ; ASCII 97
    db 32,32,56,36,36,36,56,0 ; ASCII 98
    db 0,0,28,32,32,32,28,0 ; ASCII 99
    db 4,4,28,36,36,36,28,0 ; ASCII 100
    db 0,0,24,36,60,32,28,0 ; ASCII 101
    db 16,16,60,16,16,16,16,0 ; ASCII 102
    db 0,0,28,36,36,36,28,4 ; ASCII 103
    db 32,32,60,36,36,36,36,0 ; ASCII 104
    db 0,0,48,16,16,16,124,0 ; ASCII 105
    db 0,0,24,8,8,8,8,8 ; ASCII 106
    db 32,32,36,40,48,40,36,0 ; ASCII 107
    db 16,16,16,16,16,16,12,0 ; ASCII 108
    db 0,0,62,42,42,42,42,0 ; ASCII 109
    db 0,0,60,36,36,36,36,0 ; ASCII 110
    db 0,0,24,36,36,36,24,0 ; ASCII 111
    db 0,0,56,36,36,36,56,32 ; ASCII 112
    db 0,0,28,36,36,36,28,4 ; ASCII 113
    db 0,0,28,16,16,16,16,0 ; ASCII 114
    db 0,0,60,32,28,4,60,0 ; ASCII 115
    db 0,16,60,16,16,16,28,0 ; ASCII 116
    db 0,0,36,36,36,36,60,0 ; ASCII 117
    db 0,0,36,36,24,24,24,0 ; ASCII 118
    db 0,0,68,84,40,40,40,0 ; ASCII 119
    db 0,0,36,24,24,24,36,0 ; ASCII 120
    db 0,0,36,36,24,24,16,16 ; ASCII 121
    db 0,0,60,8,24,16,60,0 ; ASCII 122
    db 16,16,32,16,16,16,24,0 ; ASCII 123
    db 16,16,16,16,16,16,16,16 ; ASCII 124
    db 16,16,8,16,16,16,48,0 ; ASCII 125
    db 0,0,0,56,6,0,0,0 ; ASCII 126
msg_video_g db 13,10,'Video: grafico CGA 320x200',13,10,'$'
msg_video_t db 13,10,'Video: texto 80x25',13,10,'$'
msg_graf_titulo db 'JOGO DA VELHA - CGA',0
msg_graf_vez db 'Vez: ',0
msg_graf_casa db 'Escolha: 1-9   0=sair',0
msg_graf_erro db 'Jogada invalida ou casa ocupada!',0
msg_graf_final db 'Vencedor: ',0
msg_graf_empate db 'Empate!',0
msg_graf_pausa db 'Pressione uma tecla',0
msg_graf_cpu db 'Computador jogando',0
; Vetores de coordenadas dos centros das nove casas.
coord_x dw 112,160,208,112,160,208,112,160,208
coord_y dw 58,58,58,96,96,96,134,134,134
; Vetores das linhas da grade.
grade_x dw 136,184
grade_y dw 77,115
o_dx dw 1,1,0,-1,-1,-1,0,1
o_dy dw 0,1,1,1,0,-1,-1,-1
o_tam dw 12,6,12,6,12,6,12,6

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

    call ui_menu
    call grafico_tecla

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
    call grafico_tecla
    jmp menu_principal

; ==========================================================
; MODO JOGADOR CONTRA JOGADOR
; ==========================================================

modo_dois:
    call limpar_tela

    mov modo, 1

    call reiniciar_tabuleiro

    jmp escolher_marca

; ==========================================================
; MODO JOGADOR CONTRA COMPUTADOR
; ==========================================================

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

; ==========================================================
; ESCOLHA DA MARCA
; ==========================================================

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

; ==========================================================
; CICLO PRINCIPAL DA PARTIDA
; ==========================================================

ciclo_jogo:
    cmp video_grafico, 0
    je ciclo_texto
    call desenhar_grafico
    jmp decidir_turno
ciclo_texto:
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
    cmp video_grafico, 0
    je cpu_texto
    call jogada_computador
    call desenhar_grafico
    lea si, msg_graf_cpu
    mov dx, 0102h
    mov bl, 3
    call graf_texto
    lea si, msg_graf_pausa
    mov dx, 0302h
    call graf_texto
    call grafico_tecla
    jmp verificar_resultado
cpu_texto:
    call jogada_computador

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
    cmp video_grafico, 0
    je resultado_ui_texto
    call grafico_resultado
resultado_ui_texto:
    call ui_partida
    lea si, ui_revanche
    mov dx, 1605h
    mov bl, 0Eh
    call ui_texto
perguntar_revanche:
    call grafico_tecla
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

; ==========================================================
; ABANDONO DA PARTIDA
; ==========================================================

partida_abandonada:
    call limpar_tela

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

; ==========================================================
; SUB-ROTINA: PAUSAR
; ==========================================================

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
    mov linha_vitoria, 0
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
; SUB-ROTINA: MOSTRAR IDENTIDADE
; Entrada: AL = marca X ou O. Preserva DX e AL.
; No modo de dois jogadores, jogador_humano guarda a marca
; escolhida pelo jogador 1. X continua iniciando a partida.
; ==========================================================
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

; ==========================================================
; SUB-ROTINA: JOGADA HUMANA
; ==========================================================
; Valida a entrada, converte ASCII para indice e
; verifica se a casa esta disponivel.
; ==========================================================

jogada_humana proc near

solicitar_jogada:
    cmp video_grafico, 0
    je solicitar_texto
    call grafico_prompt
    call grafico_tecla
    jmp interpretar_jogada
solicitar_texto:
    call grafico_tecla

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
    cmp video_grafico, 0
    je posicao_invalida_texto
    call grafico_erro
    jmp solicitar_jogada
posicao_invalida_texto:
    call ui_mostrar_erro

    jmp solicitar_jogada

casa_ocupada:
    cmp video_grafico, 0
    je casa_ocupada_texto
    call grafico_erro
    jmp solicitar_jogada
casa_ocupada_texto:
    call ui_mostrar_erro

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
;   Seleciona uma casa livre a partir de um indice baseado no relogio.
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

; ==========================================================
; REGISTRO DA JOGADA DO COMPUTADOR
; ==========================================================

registrar_jogada_cpu:

    mov al, computador

    mov tabuleiro[bx], al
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


; ==========================================================
; MODO GRAFICO CGA 04h (320x200, 4 cores)
; Escrita direta na memoria B800h, com linhas intercaladas.
; ==========================================================
; Entrada CX=x, DX=y, AL=cor. Preserva registradores.
pixel proc near
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push es
    cmp cx, 320
    jae pixel_fim
    cmp dx, 200
    jae pixel_fim
    ; CGA: duas linhas intercaladas, 80 bytes por linha.
    ; Offset = (y/2)*80 + (y mod 2)*8192 + x/4.
    ; Cada byte contem quatro pixels de dois bits.
    mov bl, al
    and bl, 3
    mov ax, dx
    mov di, dx
    and di, 1
    shr ax, 1
    mov si, 80
    mul si
    cmp di, 0
    je pixel_par
    add ax, 2000h
pixel_par:
    mov di, ax
    mov ax, cx
    shr ax, 1
    shr ax, 1
    add di, ax
    and cl, 3
    xor cl, 3
    shl cl, 1
    mov al, 3
    shl al, cl
    not al
    shl bl, cl
    mov dx, 0B800h
    mov es, dx
    and al, es:[di]
    or al, bl
    mov es:[di], al
pixel_fim:
    pop es
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
pixel endp

 ; Texto grafico sem cursor ou teletipo da BIOS.
graf_texto proc near
    push ax
    push bx
    push dx
    push si
    mov graf_cor, bl
    call graf_posicionar
graf_texto_loop:
    mov al, [si]
    inc si
    or al, al
    jz graf_texto_fim
    call graf_char
    jmp graf_texto_loop
graf_texto_fim:
    pop si
    pop dx
    pop bx
    pop ax
    ret
graf_texto endp

graf_posicionar proc near
    push ax
    xor ax, ax
    mov al, dl
    shl ax, 1
    shl ax, 1
    shl ax, 1
    mov graf_x, ax
    xor ax, ax
    mov al, dh
    shl ax, 1
    shl ax, 1
    shl ax, 1
    mov graf_y, ax
    pop ax
    ret
graf_posicionar endp

; Cada bit da fonte e desenhado pela mesma rotina pixel da grade.
graf_char proc near
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push bp
    cmp al, 32
    jb gc_fim
    cmp al, 126
    ja gc_fim
    cmp graf_x, 312
    ja gc_fim
    cmp graf_y, 192
    ja gc_fim
    sub al, 32
    xor ah, ah
    shl ax, 1
    shl ax, 1
    shl ax, 1
    lea si, graf_fonte
    add si, ax
    mov dx, graf_y
    mov bp, 8
gc_linha:
    mov bl, [si]
    inc si
    mov cx, graf_x
    mov di, 8
gc_bit:
    mov al, 0
    test bl, 80h
    jz gc_grava
    mov al, graf_cor
gc_grava:
    call pixel
    shl bl, 1
    inc cx
    dec di
    jnz gc_bit
    inc dx
    dec bp
    jnz gc_linha
    add graf_x, 8
gc_fim:
    pop bp
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
graf_char endp

; Leitura BIOS: AH=00h retorna ASCII em AL.
grafico_tecla proc near
    xor ah, ah
    int 16h
    cmp al, 0
    je grafico_tecla
    cmp al, 13
    je grafico_tecla
    ret
grafico_tecla endp

; Desenha a grade percorrendo vetores de coordenadas.
desenhar_grafico proc near
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push es
    mov ax, 0004h
    int 10h
    mov ax, 0B800h
    mov es, ax
    xor di, di
    xor ax, ax
    mov cx, 8192
    cld
    rep stosw
    pop es
    lea si, msg_graf_titulo
    mov dx, 000Ah
    mov bl, 3
    call graf_texto
    xor si, si
grade_vertical:
    mov cx, grade_x[si]
    mov dx, 38
    mov al, 3
grade_vertical_pixel:
    call pixel
    inc dx
    cmp dx, 153
    jb grade_vertical_pixel
    add si, 2
    cmp si, 4
    jb grade_vertical
    xor si, si
grade_horizontal:
    mov dx, grade_y[si]
    mov cx, 88
    mov al, 3
grade_horizontal_pixel:
    call pixel
    inc cx
    cmp cx, 232
    jb grade_horizontal_pixel
    add si, 2
    cmp si, 4
    jb grade_horizontal
    xor bx, bx
graf_casas:
    mov si, bx
    shl si, 1
    mov cx, coord_x[si]
    mov dx, coord_y[si]
    mov al, tabuleiro[bx]
    cmp al, 'X'
    jne graf_ver_o
    call desenhar_x
    jmp graf_proxima
graf_ver_o:
    cmp al, 'O'
    jne graf_numero
    call desenhar_o
    jmp graf_proxima
graf_numero:
    ; Converte coordenadas de pixels para celulas de texto 8x8.
    push bx
    push ax
    mov ax, cx
    mov cl, 3
    shr ax, cl
    mov di, ax
    mov ax, dx
    shr ax, cl
    mov dh, al
    mov ax, di
    mov dl, al
    call graf_posicionar
    pop ax
    mov graf_cor, 3
    call graf_char
    pop bx
graf_proxima:
    inc bx
    cmp bx, 9
    jb graf_casas
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
desenhar_grafico endp

; X vermelho: duas diagonais, 25 pixels cada.
desenhar_x proc near
    push ax
    push cx
    push dx
    push si
    sub cx, 12
    sub dx, 12
    mov si, 25
    mov al, 2
x_diagonal1:
    call pixel
    inc cx
    inc dx
    dec si
    jnz x_diagonal1
    sub cx, 25
    dec dx
    mov si, 25
x_diagonal2:
    call pixel
    inc cx
    dec dx
    dec si
    jnz x_diagonal2
    pop si
    pop dx
    pop cx
    pop ax
    ret
desenhar_x endp

; O verde: contorno octogonal, calculado por oito direcoes.
; Vetores de deslocamento representam os oito lados.
desenhar_o proc near
    push ax
    push bx
    push cx
    push dx
    push si
    sub cx, 6
    sub dx, 12
    xor si, si
    mov al, 1
o_lado:
    mov bx, o_tam[si]
o_pixel:
    call pixel
    add cx, o_dx[si]
    add dx, o_dy[si]
    dec bx
    jnz o_pixel
    add si, 2
    cmp si, 16
    jb o_lado
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
desenhar_o endp

; Area de comandos: linhas 1 a 3, acima da grade.
grafico_prompt proc near
    push ax
    push bx
    push dx
    push si
    lea si, msg_graf_vez
    mov dx, 0102h
    mov bl, 3
    call graf_texto
    mov al, jogador_atual
    call graf_char
    lea si, msg_graf_casa
    mov dx, 0202h
    mov bl, 1
    call graf_texto
    pop si
    pop dx
    pop bx
    pop ax
    ret
grafico_prompt endp

grafico_erro proc near
    push bx
    push dx
    push si
    lea si, msg_graf_erro
    mov dx, 0302h
    mov bl, 2
    call graf_texto
    pop si
    pop dx
    pop bx
    ret
grafico_erro endp

grafico_resultado proc near
    call desenhar_grafico
    mov dx, 0102h
    mov bl, 1
    cmp vencedor, 0
    je graf_resultado_empate
    lea si, msg_graf_final
    call graf_texto
    mov al, vencedor
    call graf_char
    jmp graf_resultado_pausa
graf_resultado_empate:
    lea si, msg_graf_empate
    call graf_texto
graf_resultado_pausa:
    lea si, msg_graf_pausa
    mov dx, 0302h
    call graf_texto
    call grafico_tecla
    ret
grafico_resultado endp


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
    lea si, ui_menu_0
    mov dx, 060Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_1
    mov dx, 070Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_2
    mov dx, 080Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_3
    mov dx, 090Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_4
    mov dx, 0A0Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_5
    mov dx, 0B0Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_6
    mov dx, 0C0Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_7
    mov dx, 0D0Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_8
    mov dx, 0E0Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_9
    mov dx, 0F0Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_10
    mov dx, 100Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_11
    mov dx, 110Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_12
    mov dx, 120Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_13
    mov dx, 130Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_14
    mov dx, 140Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_menu_15
    mov dx, 0713h
    mov bl, 00Fh
    call ui_texto
    lea si, ui_menu_16
    mov dx, 0913h
    mov bl, 00Fh
    call ui_texto
    lea si, ui_menu_17
    mov dx, 0B13h
    mov bl, 00Fh
    call ui_texto
    lea si, ui_menu_18
    mov dx, 0D13h
    mov bl, 00Fh
    call ui_texto
    lea si, ui_menu_19
    mov dx, 0F13h
    mov bl, 00Fh
    call ui_texto
    lea si, ui_menu_21
    mov dx, 1113h
    mov bl, 00Fh
    call ui_texto
    lea si, ui_menu_22
    mov dx, 1610h
    mov bl, 00Eh
    call ui_texto
    lea si, ui_modo_t
    cmp video_grafico, 0
    je ui_menu_modo
    lea si, ui_modo_g
ui_menu_modo:
    mov dx, 150Fh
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
    lea si, ui_jogo_0
    mov dx, 0605h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_1
    mov dx, 0705h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_2
    mov dx, 0805h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_3
    mov dx, 0905h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_4
    mov dx, 0A05h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_5
    mov dx, 0B05h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_6
    mov dx, 0C05h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_7
    mov dx, 0D05h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_8
    mov dx, 0E05h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_9
    mov dx, 0F05h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_10
    mov dx, 1005h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_11
    mov dx, 1105h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_12
    mov dx, 1205h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_13
    mov dx, 1305h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_14
    mov dx, 1405h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_15
    mov dx, 062Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_16
    mov dx, 072Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_17
    mov dx, 082Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_18
    mov dx, 092Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_19
    mov dx, 0A2Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_20
    mov dx, 0B2Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_21
    mov dx, 0C2Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_22
    mov dx, 0D2Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_23
    mov dx, 0E2Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_24
    mov dx, 102Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_25
    mov dx, 112Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_26
    mov dx, 122Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_27
    mov dx, 132Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_28
    mov dx, 142Dh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_29
    mov dx, 0731h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_30
    mov dx, 0930h
    mov bl, 00Ch
    call ui_texto
    lea si, ui_jogo_31
    mov dx, 0A30h
    mov bl, 00Ah
    call ui_texto
    lea si, ui_jogo_32
    mov dx, 0B30h
    mov bl, 00Fh
    call ui_texto
    lea si, ui_jogo_33
    mov dx, 0C30h
    mov bl, 00Fh
    call ui_texto
    lea si, ui_jogo_34
    mov dx, 0B07h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_35
    mov dx, 0F07h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_36
    mov dx, 0812h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_37
    mov dx, 081Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_38
    mov dx, 0912h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_39
    mov dx, 091Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_40
    mov dx, 0A12h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_41
    mov dx, 0A1Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_42
    mov dx, 0C12h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_43
    mov dx, 0C1Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_44
    mov dx, 0D12h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_45
    mov dx, 0D1Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_46
    mov dx, 0E12h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_47
    mov dx, 0E1Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_48
    mov dx, 1012h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_49
    mov dx, 101Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_50
    mov dx, 1112h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_51
    mov dx, 111Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_52
    mov dx, 1212h
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_53
    mov dx, 121Eh
    mov bl, 00Bh
    call ui_texto
    lea si, ui_jogo_54
    mov dx, 1330h
    mov bl, 007h
    call ui_texto
    lea si, ui_jogo_55
    mov dx, 1605h
    mov bl, 008h
    call ui_texto
    xor di, di
ui_casas:
    mov al, tabuleiro[di]
    mov ui_marca, al
    mov bx, di
    shl bx, 1
    mov dx, ui_pos[bx]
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
    mov dx, 1805h
    mov bl, 0Ch
    call ui_texto
    ret
ui_mostrar_erro endp

end main
