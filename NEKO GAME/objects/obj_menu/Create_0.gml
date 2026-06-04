// Lista de opções do menu principal
opcoes = ["Iniciar Partida", "Configurações", "Créditos", "Sair"];

// Estados possíveis: "principal", "configuracoes", "creditos"
tela_atual = "principal"; 

// Variáveis de controle para o som (Configurações)
musica_ligada = true;
sfx_ligado = true;

// Lista de opções para a tela de configurações
opcoes_config = ["Música: LIGADO", "Efeitos(SFX): LIGADO", "Voltar"];


// Variável para rastrear qual botão está selecionado (0 = Iniciar, 1 = Config, etc.)
opcao_selecionada = 0;

// Configurações de tamanho e espaçamento das caixas dos botões
largura_caixa = 550;
altura_caixa = 95;
espacamento = 130; // Distância vertical entre um botão e outro

// Posição inicial do primeiro botão (X e Y) na tela
// Ajustado para ficar no lado direito
pos_x = 1400; 
pos_y = 350;


// 1. Pega a largura total do monitor
var monitor_largura = display_get_width();

// 2. Pega a altura total e desconta 70 pixels (espaço para a barra de tarefas inferior e a barra superior)
var monitor_altura_util = display_get_height() - 70;

// 3. Define o tamanho da janela usando a altura corrigida
window_set_size(monitor_largura, monitor_altura_util);

// 4. Reposiciona a janela um pouquinho para baixo do topo, para dar espaço para a barra aparecer
window_set_position(0, 35);

// 5. Ajusta a área interna do jogo para renderizar sem distorcer na nova altura util
surface_resize(application_surface, monitor_largura, monitor_altura_util);


// 1. Esconde a seta padrão do Windows
window_set_cursor(cr_none);

// 2. Define a pata como o cursor
cursor_sprite = spr_cursor_pata;


// Guarda qual era o botão focado no frame anterior (-1 significa nenhum)
opcao_focada_anterior = -1;

// Posição inicial vertical para o texto dos créditos começar subindo
creditos_y_rolagem = 900;


// Inicia a música de fundo com prioridade 10 e em LOOP (true)
audio_play_sound(som_musica_fundo, 10, true);