// Tempo restante em segundos
var tempo_restante = ceil(tempo_sobrevivencia / room_speed);

// Alinhamento do texto
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_text_transformed(
    20,
    80,
    "Tempo: " + string(tempo_restante) + "s",
    0.5, // escala horizontal
    0.5, // escala vertical
    0
);
