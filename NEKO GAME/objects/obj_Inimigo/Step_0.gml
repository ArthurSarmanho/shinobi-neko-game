if (x < obj_Jogador.x) {
    hspeed = 1;
    sprite_index = spr_Inimigo_direita;
}
else if (x > obj_Jogador.x) {
    hspeed = -1;
    sprite_index = spr_Inimigo_esquerda;
}

if (y > obj_Jogador.y) {
    vspeed = -1;
    sprite_index = spr_Inimigo_costa;
}
else if (y < obj_Jogador.y) {
    vspeed = 1;
    sprite_index = spr_Inimigo_frontal;
}