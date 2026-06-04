// DEFINIÇÃO PADRÃO: Garante que o menu principal conheça a largura original
var largura_caixa = 550; 

// Coordenadas atuais do mouse na tela GUI
var mouse_x_atual = device_mouse_x_to_gui(0);
var mouse_y_atual = device_mouse_y_to_gui(0);

// Criamos um alarme: começamos assumindo que o mouse NÃO está tocando em nada
var mouse_ta_em_cima = false;


// =====================================================================
// 1. SE ESTIVER NA TELA PRINCIPAL (Mantém na direita usando pos_x)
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
            
            // Se o jogador clicar com o botão esquerdo do mouse
            if (mouse_check_button_pressed(mb_left)) {
                audio_play_sound(som_click, 1, false); // <--- TOCA SOM DO CLIQUE!
                switch(opcao_selecionada) {
                     case 0:
                        // Iniciar Partida: Verifica se a sala existe e viaja para tela
                        if (room_exists(Sala1)) {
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
                        opcao_selecionada = -1; // Reseta a seleção para não bugar
                        creditos_y_rolagem = 900; // <--- RESET DA ROLAGEM: O texto volta para baixo ao entrar na tela!
                        break;
                        
                    case 3:
                        // Sair: Fecha o jogo instantaneamente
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
    
    // Descobre o centro da tela para bater com o desenho do Draw GUI
    var centro_x_tela = display_get_gui_width() / 2;
    
    // Verificar se o mouse está em cima de alguma das caixas de configuração
    for (var i = 0; i < array_length(opcoes_config); i++) {
        var bx1 = centro_x_tela - (largura_caixa / 2); // Atualizado para o centro
        var bx2 = centro_x_tela + (largura_caixa / 2); // Atualizado para o centro
        var by1 = pos_y + (i * espacamento) - (altura_caixa / 2);
        var by2 = pos_y + (i * espacamento) + (altura_caixa / 2);
        
        if (mouse_x_atual > bx1 && mouse_x_atual < bx2 && mouse_y_atual > by1 && mouse_y_atual < by2) {
            opcao_selecionada = i; 
            mouse_ta_em_cima = true; 
            
            if (mouse_check_button_pressed(mb_left)) {
                audio_play_sound(som_click, 1, false); // <--- TOCA SOM DO CLIQUE!
                switch(opcao_selecionada) {
                    case 0:
                        // Alterna o estado da música (LIGADO / DESLIGADO)
                        musica_ligada = !musica_ligada;
                        if (musica_ligada) {
                            opcoes_config[0] = "Música: LIGADO";
                            // Devolve o volume da música de fundo para 100% instantaneamente
                            audio_sound_gain(som_musica_fundo, 1, 0);
                        } else {
                            opcoes_config[0] = "Música: DESLIGADO";
                            // Muta a música de fundo deixando o volume em 0 instantaneamente
                            audio_sound_gain(som_musica_fundo, 0, 0);
                        }
                        break;
                        
                    case 1:
                        // Alterna o estado dos efeitos sonoros (LIGADO / DESLIGADO)
                        sfx_ligado = !sfx_ligado;
                        if (sfx_ligado) {
                            opcoes_config[1] = "Efeitos(SFX): LIGADO";
                            // Devolve o volume dos efeitos para 100%
                            audio_sound_gain(som_hover_sfx, 1, 0);
                            audio_sound_gain(som_click, 1, 0);
                        } else {
                            opcoes_config[1] = "Efeitos(SFX): DESLIGADO";
                            // Muta os efeitos sonoros do menu deixando o volume em 0
                            audio_sound_gain(som_hover_sfx, 0, 0);
                            audio_sound_gain(som_click, 0, 0);
                        }
                        break;
                        
                    case 2:
                        // Botão Voltar
                        tela_atual = "principal";
                        opcao_selecionada = -1;
                        break;
                }
            }
        }
    }
}

// =====================================================================
// 3. SE ESTIVER NA TELA DE CRÉDITOS
else if (tela_atual == "creditos") {
    
    // Descobre o centro da tela para bater com o desenho do Draw GUI
    var centro_x_tela = display_get_gui_width() / 2;
    
    // ATUALIZADO: Mudamos de 2.5 para 4.5 para bater com o rodapé do Draw GUI
    var bx1 = centro_x_tela - (largura_caixa / 2); 
    var bx2 = centro_x_tela + (largura_caixa / 2); 
    var by1 = pos_y + (4.5 * espacamento) - (altura_caixa / 2);
    var by2 = pos_y + (4.5 * espacamento) + (altura_caixa / 2);
    
    // Verifica se o mouse está em cima do botão Voltar dos créditos
    if (mouse_x_atual > bx1 && mouse_x_atual < bx2 && mouse_y_atual > by1 && mouse_y_atual < by2) {
        opcao_selecionada = 0; // Como só tem 1 botão selecionável, indexamos como 0 para acender
        mouse_ta_em_cima = true;
        
        if (mouse_check_button_pressed(mb_left)) {
            audio_play_sound(som_click, 1, false); // <--- TOCA SOM DO CLIQUE!
            tela_atual = "principal";
            opcao_selecionada = -1;
        }
    }
}


// FIM DO LOOP: Se o mouse percorreu a tela ativa e não tocou em nenhum botão válido...
if (mouse_ta_em_cima == false) {
    opcao_selecionada = -1; // Desmarca tudo (nenhum fica laranja)
}

// =====================================================================
// [SISTEMA DE MOVIMENTAÇÃO DOS CRÉDITOS]
// Reduz o valor vertical continuamente para fazer o texto subir suave
if (tela_atual == "creditos") {
    if (creditos_y_rolagem > -400) { 
        creditos_y_rolagem -= 1.5;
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