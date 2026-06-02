hp = 10;

atacando = false;

sprite_index = spr_Inimigo_direita;
visible = true;

state = "chase";

// tempo entre ataques
attack_cooldown = 5;
attack_delay = 60; // 1 segundo (ajuste se quiser)

// pausa depois do ataque (respirar)
attack_pause = 2;
pause_time = 2;

// velocidade
move_speed = 1.5;