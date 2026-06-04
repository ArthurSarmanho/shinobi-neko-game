var largura_caixa = 550; 

// Alinhamento do texto para ficar centralizado dentro das caixas
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
var espessura_borda = 4;

// Descobre o centro horizontal da tela dinamicamente para as novas abas
var centro_x = display_get_gui_width() / 2;


// =====================================================================
// 1. DESENHA TELA PRINCIPAL
if (tela_atual == "principal") {

    for (var i = 0; i < array_length(opcoes); i++) {
        var bx1 = pos_x - (largura_caixa / 2); 
        var bx2 = pos_x + (largura_caixa / 2);
        var by1 = pos_y + (i * espacamento) - (altura_caixa / 2); 
        var by2 = pos_y + (i * espacamento) + (altura_caixa / 2);
        
        var cor_caixa = (opcao_selecionada == i) ? make_color_rgb(235, 94, 40) : make_color_rgb(20, 35, 45);
        var cor_texto = (opcao_selecionada == i) ? c_white : make_color_rgb(140, 220, 230);
        
        draw_set_color(cor_caixa); draw_set_alpha(0.85);
        draw_rectangle(bx1, by1, bx2, by2, false);
        
        draw_set_color((opcao_selecionada == i) ? c_white : make_color_rgb(0, 180, 200)); draw_set_alpha(1.0);
        for (var j = 0; j < espessura_borda; j++) draw_rectangle(bx1 - j, by1 - j, bx2 + j, by2 + j, true);
        
        draw_set_color(cor_texto); draw_set_font(fnt_menu);
        draw_text(pos_x, pos_y + (i * espacamento), opcoes[i]);
    }
}

// =====================================================================
// 2. DESENHA TELA DE CONFIGURAÇÕES
else if (tela_atual == "configuracoes") {
    
    var largura_caixa = 750;
    
    // DESENHA A SPRITE DO MENU PRINCIPAL NO FUNDO!
    draw_sprite_stretched(spr_fundo_menu, 0, 0, 0, display_get_gui_width(), display_get_gui_height());
    
    // Título da Tela centralizado no topo do painel
    draw_set_color(c_white); draw_set_font(fnt_menu);
    draw_text(centro_x, pos_y - espacamento, "CONFIGURAÇÕES");

    for (var i = 0; i < array_length(opcoes_config); i++) {
        bx1 = centro_x - (largura_caixa / 2); 
        bx2 = centro_x + (largura_caixa / 2);
        by1 = pos_y + (i * espacamento) - (altura_caixa / 2); 
        by2 = pos_y + (i * espacamento) + (altura_caixa / 2);
        
        var cor_caixa = (opcao_selecionada == i) ? make_color_rgb(235, 94, 40) : make_color_rgb(20, 35, 45);
        var cor_texto = (opcao_selecionada == i) ? c_white : make_color_rgb(140, 220, 230);
        
        draw_set_color(cor_caixa); draw_set_alpha(0.85);
        draw_rectangle(bx1, by1, bx2, by2, false);
        
        draw_set_color((opcao_selecionada == i) ? c_white : make_color_rgb(0, 180, 200)); draw_set_alpha(1.0);
        for (var j = 0; j < espessura_borda; j++) draw_rectangle(bx1 - j, by1 - j, bx2 + j, by2 + j, true);
        
        draw_set_color(cor_texto);
        draw_text(centro_x, pos_y + (i * espacamento), opcoes_config[i]);
    }
}

// =====================================================================
// 3. DESENHA TELA DE CRÉDITOS
else if (tela_atual == "creditos") {
    
    // Garante que o botão voltar use o tamanho original padrão do menu
    var largura_caixa = 550; 
    
    // DESENHA A SPRITE DO MENU PRINCIPAL NO FUNDO!
    draw_sprite_stretched(spr_fundo_menu, 0, 0, 0, display_get_gui_width(), display_get_gui_height());
    
    // -----------------------------------------------------------------
    // LÓGICA DA ROLAGEM: NOMES UM ABAIXO DO OUTRO E FONTES
    draw_set_font(fnt_menu);
    
    // Título da Seção da Equipe
    draw_set_color(c_white);
    draw_text(centro_x, creditos_y_rolagem, "--- SHINOBI NEKO EQUIPE ---");
    
    // Nomes um abaixo do outro
    draw_set_color(make_color_rgb(140, 220, 230));
    draw_text(centro_x, creditos_y_rolagem + 60, "Arthur de Morais Sarmanho");
    draw_text(centro_x, creditos_y_rolagem + 115, "Byanca Joquiny Mendes Sousa");
    draw_text(centro_x, creditos_y_rolagem + 170, "Carlos William Pereira Martins");
    draw_text(centro_x, creditos_y_rolagem + 225, "Marcos André dos Santos Cutrim");
    draw_text(centro_x, creditos_y_rolagem + 280, "Mateus Felipe Abreu Batista");
    draw_text(centro_x, creditos_y_rolagem + 335, "Millena Giusti Furtado Boais");
    
    // Créditos de Bibliotecas e Áudios
    draw_set_color(c_white);
    draw_text(centro_x, creditos_y_rolagem + 420, "--- RECURSOS E BIBLIOTECAS ---");
    
    draw_set_color(c_gray);
    draw_text(centro_x, creditos_y_rolagem + 475, "Música de Fundo:");
    draw_text(centro_x, creditos_y_rolagem + 530, "Efeitos Sonoros (SFX): ");
    draw_text(centro_x, creditos_y_rolagem + 585, "Design Gráfico & Artes: ");
    draw_text(centro_x, creditos_y_rolagem + 640, "Engine de Desenvolvimento: GameMaker 2");
    // -----------------------------------------------------------------

    // =====================================================================
    // BOTÃO VOLTAR
    var bx1 = centro_x - (largura_caixa / 2); 
    var bx2 = centro_x + (largura_caixa / 2);
    
    var by1 = pos_y + (4.5 * espacamento) - (altura_caixa / 2); 
    var by2 = pos_y + (4.5 * espacamento) + (altura_caixa / 2);
    
    var cor_caixa = (opcao_selecionada == 0) ? make_color_rgb(235, 94, 40) : make_color_rgb(20, 35, 45);
    
    draw_set_color(cor_caixa); draw_set_alpha(0.85);
    draw_rectangle(bx1, by1, bx2, by2, false);
    
    draw_set_color((opcao_selecionada == 0) ? c_white : make_color_rgb(0, 180, 200)); draw_set_alpha(1.0);
    for (var j = 0; j < espessura_borda; j++) draw_rectangle(bx1 - j, by1 - j, bx2 + j, by2 + j, true);
    
    draw_set_color((opcao_selecionada == 0) ? c_white : make_color_rgb(140, 220, 230));
    draw_text(centro_x, pos_y + (4.5 * espacamento), "Voltar");
}

// Reseta os padrões do GameMaker para não bugar outros objetos
draw_set_alpha(1.0); 
draw_set_halign(fa_left); 
draw_set_valign(fa_top);