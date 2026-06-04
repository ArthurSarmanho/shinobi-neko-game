var largura_caixa = 550; 

// Alinhamento do texto para ficar centralizado dentro das caixas
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
var espessura_borda = 4;

// Descobre o centro horizontal da tela dinamicamente para as novas abas
var centro_x = display_get_gui_width() / 2;

// PADRÃO DE TAMANHO DO BOTÃO VOLTAR
var largura_voltar = 380;
var altura_voltar = 85;


// =====================================================================
// 1. DESENHA TELA PRINCIPAL
if (tela_atual == "principal") {
	var logo_pequena_x = display_get_gui_width() - 448; 
    draw_sprite_ext(spr_nomegame, 0, logo_pequena_x, 945, 0.1648873, 0.1452992, 0, c_white, 1.0);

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
    
    // DESENHA A SPRITE DO FUNDO DA TELA
    draw_sprite_stretched(spr_fundo_confg_e_creditos, 0, 0, 0, display_get_gui_width(), display_get_gui_height());
    
    // Logo com os valores exatos de escala
    var logo_pequena_x = display_get_gui_width() - 448; 
    draw_sprite_ext(spr_nomegame, 0, logo_pequena_x, 945, 0.1648873, 0.1452992, 0, c_white, 1.0);
    
    draw_set_color(make_color_rgb(235, 94, 40)); draw_set_font(fnt_menu);
    draw_text_transformed(centro_x, pos_y - espacamento, "CONFIGURAÇÕES", 1.6, 1.6, 0);

    for (var i = 0; i < array_length(opcoes_config) - 1; i++) {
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

    // BOTÃO VOLTAR EM CONFIGURAÇÕES
    var bx1 = centro_x - (largura_voltar / 2); 
    var bx2 = centro_x + (largura_voltar / 2);
    var by1 = pos_y + (2 * espacamento) - (altura_voltar / 2); 
    var by2 = pos_y + (2 * espacamento) + (altura_voltar / 2);
    
    var cor_caixa = (opcao_selecionada == 2) ? make_color_rgb(235, 94, 40) : make_color_rgb(20, 35, 45);
    
    draw_set_color(cor_caixa); draw_set_alpha(0.85);
    draw_rectangle(bx1, by1, bx2, by2, false);
    
    draw_set_color((opcao_selecionada == 2) ? c_white : make_color_rgb(0, 180, 200)); draw_set_alpha(1.0);
    for (var j = 0; j < espessura_borda; j++) draw_rectangle(bx1 - j, by1 - j, bx2 + j, by2 + j, true);
    
    draw_set_color((opcao_selecionada == 2) ? c_white : make_color_rgb(140, 220, 230));
    draw_text(centro_x, pos_y + (2 * espacamento), "Voltar");
}

// =====================================================================
// 3. DESENHA TELA DE CRÉDITOS
else if (tela_atual == "creditos") {
    
    // DESENHA A SPRITE DO FUNDO DA TELA!
    draw_sprite_stretched(spr_fundo_confg_e_creditos, 0, 0, 0, display_get_gui_width(), display_get_gui_height());
    
    var logo_pequena_x = display_get_gui_width() - 448; 
    draw_sprite_ext(spr_nomegame, 0, logo_pequena_x, 945, 0.1648873, 0.1452992, 0, c_white, 1.0);
    
    // -----------------------------------------------------------------
    // LÓGICA DA ROLAGEM: NOMES UM ABAIXO DO OUTRO E FONTES
    draw_set_font(fnt_menu);
    draw_set_alpha(1.0); // Garante opacidade total para os textos
    
    // Título da Seção da Equipe
    draw_set_color(make_color_rgb(235, 94, 40));
	draw_text_transformed(centro_x, creditos_y_rolagem, "--- CRÉDITOS SHINOBI NEKO EQUIPE ---", 1.5, 1.5, 0);
    
    // Nomes um abaixo do outro (Azul-claro)
    draw_set_color(make_color_rgb(140, 220, 230));
    draw_text(centro_x, creditos_y_rolagem + 65, "Arthur de Morais Sarmanho (Desenvolvedor)");
    draw_text(centro_x, creditos_y_rolagem + 120, "Byanca Joquiny Mendes Sousa (Artista)");
    draw_text(centro_x, creditos_y_rolagem + 175, "Carlos William Pereira Martins (Artista)");
    draw_text(centro_x, creditos_y_rolagem + 230, "Marcos André dos Santos Cutrim (Desenvolvedor)");
    draw_text(centro_x, creditos_y_rolagem + 285, "Mateus Felipe Abreu Batista (Desenvolvedor)");
    draw_text(centro_x, creditos_y_rolagem + 340, "Millena Giusti Furtado Boais (Artista)");
    
    // Créditos de Bibliotecas e Áudios
    draw_set_color(make_color_rgb(235, 94, 40));
	draw_text_transformed(centro_x, creditos_y_rolagem + 425, "--- RECURSOS E BIBLIOTECAS ---", 1.5, 1.5, 0);
    
    // Conteúdo das fontes (Azul-claro com quebra de linha \n)
    draw_set_color(make_color_rgb(140, 220, 230));
    
    // --- ÁUDIO 1: MÚSICA DE FUNDO
    draw_text(centro_x, creditos_y_rolagem + 480, "Música de Fundo: \"Mysterious Game Loop - The Castle\"");
    draw_text(centro_x, creditos_y_rolagem + 535, "Autor: Venus17 | Fonte: Freesound.org | Licença: CC0");
    
    // --- ÁUDIO 2: SFX CLICK
    draw_text(centro_x, creditos_y_rolagem + 615, "SFX Lâmina (Click): \"Taking out knife\"");
    draw_text(centro_x, creditos_y_rolagem + 670, "Autor: u_dtbxmnju4i | Fonte: Pixabay.com | Licença: Pixabay");
    
    // --- ÁUDIO 3: SFX HOVER
    draw_text(centro_x, creditos_y_rolagem + 750, "SFX Espada (Hover): \"Sword swing SFX\"");
    draw_text(centro_x, creditos_y_rolagem + 805, "Autor: OxidVideos | Fonte: Pixabay.com | Licença: Pixabay");
    
    // --- ARTES E DESIGN ---
    draw_text(centro_x, creditos_y_rolagem + 885, "Design de Interface & Layouts: Criação via Canva E Geração por IA)");
    draw_text(centro_x, creditos_y_rolagem + 940, "Artes de Fundo & Resoluções: Geração por IA & Upscaling 4K");
    
    // --- ENGINE ---
    draw_text(centro_x, creditos_y_rolagem + 1020, "Engine de Desenvolvimento: GameMaker 2 (v2024)");

	draw_sprite_ext(spr_nomegame, 0, centro_x - 550, creditos_y_rolagem + 1350, 0.4, 0.4, 0, c_white, 1.0);
	
    // BOTÃO VOLTAR EM CRÉDITOS
    var bx1 = centro_x - (largura_voltar / 2); 
    var bx2 = centro_x + (largura_voltar / 2);
    var by1 = pos_y + (4.5 * espacamento) - (altura_voltar / 2); 
    var by2 = pos_y + (4.5 * espacamento) + (altura_voltar / 2);
    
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