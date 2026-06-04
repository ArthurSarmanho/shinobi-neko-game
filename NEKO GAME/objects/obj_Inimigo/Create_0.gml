hp = 1;

atacando = false;

sprite_index = spr_Inimigo_direita;
visible = true;
depth = -100;

state = "chase";

// tempo entre ataques
attack_cooldown = 5;
attack_delay = 60;

// pausa depois do ataque
attack_pause = 2;
pause_time = 2;

// velocidade bem mais lenta
move_speed = 1.5;

// deslocamento para não empilhar todos os ratos
offset_x = irandom_range(-60, 60);
offset_y = irandom_range(-60, 60);