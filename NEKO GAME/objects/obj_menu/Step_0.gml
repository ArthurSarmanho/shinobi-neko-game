// DEFINIÇÃO PADRÃO: Garante que o menu principal conheça a largura original
var largura_caixa = 550; 

// Medidas do botão Voltar reduzido (Sincronizado com o Draw GUI)
var largura_voltar = 380;
var altura_voltar = 85;

// Coordenadas atuais do mouse na tela GUI
var mouse_x_atual = device_mouse_x_to_gui(0);
var mouse_y_atual = device_mouse_y_to_gui(0);

// Criamos um alarme: começamos assumindo que o mouse NÃO está tocando em nada
var mouse_ta_em_cima = false;


// =====================================================================
// 1. SE ESTIVER NA TELA PRINCIPAL
if (tela_atual == "principal") {
    
    // Verificar se o mouse está em cima de alguma das caixas principais
    for (var i = 0; i < array_length(opcoes); i++) {
        var bx1 = pos_x - (largura_caixa / 2);
        var bx2 = pos_x + (largura_caixa / 2);
        var by1 = pos_y + (i * espacamento) - (altura_caixa / 2);
        var by2 = pos_y + (i * espacamento) + (altura_caixa / 2);
        
        // Se o mouse estiver dentro dos limites dessa caixa específica
        if (mouse_x_atual > bx1 && mouse_x_atual < bx2 && mouse_y_atual > by1 && mouse_y_atual < by2) {
            opcao_selecionada = i; // Ativa o botão correspondente
            mouse_ta_em_cima = true; // Avisa o alarme que o mouse encontrou um botão!
            
            if (mouse_check_button_pressed(mb_left)) {
                audio_play_sound(som_click_sfx, 1, false); // <--- TOCA SOM DO CLIQUE!
                switch(opcao_selecionada) {
                     case 0:
    // Iniciar Partida

    // Tamanho da janela do jogo
    window_set_size(1280, 720);

    // Centraliza na tela
    window_center();

    if (room_exists(Sala1))
    {
        room_goto(Sala1);
    }

    break;
                        
                    case 1:
                        // Muda para a Tela de Configurações
                        tela_atual = "configuracoes";
                        opcao_selecionada = -1; // Reseta a seleção para não bugar
                        break;
                        
                    case 2:
                        // Muda para a Tela de Créditos
                        tela_atual = "creditos";
                        opcao_selecionada = -1; 
                        creditos_y_rolagem = 900; // Reset da rolagem
                        break;
                        
                    case 3:
                        // Sair
                        game_end();
                        break;
                }
            }
        }
    }
}

// =====================================================================
// 2. SE ESTIVER NA TELA DE CONFIGURAÇÕES
else if (tela_atual == "configuracoes") {
    var largura_caixa = 750;
    var centro_x_tela = display_get_gui_width() / 2;
    
    // 1. Verifica apenas as caixas de ajuste (Música e SFX) - Ignorando o Voltar do loop original
    for (var i = 0; i < array_length(opcoes_config) - 1; i++) {
        var bx1 = centro_x_tela - (largura_caixa / 2); 
        var bx2 = centro_x_tela + (largura_caixa / 2); 
        var by1 = pos_y + (i * espacamento) - (altura_caixa / 2);
        var by2 = pos_y + (i * espacamento) + (altura_caixa / 2);
        
        if (mouse_x_atual > bx1 && mouse_x_atual < bx2 && mouse_y_atual > by1 && mouse_y_atual < by2) {
            opcao_selecionada = i; 
            mouse_ta_em_cima = true; 
            
            if (mouse_check_button_pressed(mb_left)) {
                audio_play_sound(som_click_sfx, 1, false); // <--- TOCA SOM DO CLIQUE!
                switch(opcao_selecionada) {
                    case 0:
                        musica_ligada = !musica_ligada;
                        if (musica_ligada) {
                            opcoes_config[0] = "Música: LIGADO";
                            audio_sound_gain(som_musica_fundo, 1, 0);
                        } else {
                            opcoes_config[0] = "Música: DESLIGADO";
                            audio_sound_gain(som_musica_fundo, 0, 0);
                        }
                        break;
                        
                    case 1:
                        sfx_ligado = !sfx_ligado;
                        if (sfx_ligado) {
                            opcoes_config[1] = "Efeitos(SFX): LIGADO";
                            audio_sound_gain(som_hover_sfx, 1, 0);
                            audio_sound_gain(som_click_sfx, 1, 0);
                        } else {
                            opcoes_config[1] = "Efeitos(SFX): DESLIGADO";
                            audio_sound_gain(som_hover_sfx, 0, 0);
                            audio_sound_gain(som_click_sfx, 0, 0);
                        }
                        break;
                }
            }
        }
    }
    
    // 2. NOVA COLISÃO: Valida o clique no botão Voltar menor
    var bx1_v = centro_x_tela - (largura_voltar / 2);
    var bx2_v = centro_x_tela + (largura_voltar / 2);
    var by1_v = pos_y + (2 * espacamento) - (altura_voltar / 2);
    var by2_v = pos_y + (2 * espacamento) + (altura_voltar / 2);
    
    if (mouse_x_atual > bx1_v && mouse_x_atual < bx2_v && mouse_y_atual > by1_v && mouse_y_atual < by2_v) {
        opcao_selecionada = 2; // Acende como opção 2 selecionada
        mouse_ta_em_cima = true;
        
        if (mouse_check_button_pressed(mb_left)) {
            audio_play_sound(som_click_sfx, 1, false);
            tela_atual = "principal";
            opcao_selecionada = -1;
        }
    }
}

// =====================================================================
// 3. SE ESTIVER NA TELA DE CRÉDITOS
else if (tela_atual == "creditos") {
    
    var centro_x_tela = display_get_gui_width() / 2;
    
    var bx1 = centro_x_tela - (largura_voltar / 2); 
    var bx2 = centro_x_tela + (largura_voltar / 2); 
    var by1 = pos_y + (4.9 * espacamento) - (altura_voltar / 2);
    var by2 = pos_y + (4.9 * espacamento) + (altura_voltar / 2);
    
    // Verifica se o mouse está em cima do botão Voltar dos créditos
    if (mouse_x_atual > bx1 && mouse_x_atual < bx2 && mouse_y_atual > by1 && mouse_y_atual < by2) {
        opcao_selecionada = 0; 
        mouse_ta_em_cima = true;
        
        if (mouse_check_button_pressed(mb_left)) {
            audio_play_sound(som_click_sfx, 1, false); // <--- TOCA SOM DO CLIQUE!
            tela_atual = "principal";
            opcao_selecionada = -1;
        }
    }
}


// FIM DO LOOP: Se o mouse percorreu a tela ativa e não tocou em nenhum botão válido...
if (mouse_ta_em_cima == false) {
    opcao_selecionada = -1; // Desmarca tudo
}

// =====================================================================
// [SISTEMA DE MOVIMENTAÇÃO DOS CRÉDITOS]
if (tela_atual == "creditos") {
    if (creditos_y_rolagem > -1050) { 
        creditos_y_rolagem -= 1.2;
    }
}

// =====================================================================
// [SISTEMA DE SOM - HOVER]
if (opcao_selecionada != opcao_focada_anterior) {
    if (opcao_selecionada != -1) {
        audio_play_sound(som_hover_sfx, 1, false); // <--- TOCA SOM DE HOVER!
    }
    opcao_focada_anterior = opcao_selecionada; // Atualiza o histórico
}