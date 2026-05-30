// Velocidade
var mov_speed = 4;

// Entrada
var move_x = keyboard_check(vk_right) - keyboard_check(vk_left);
var move_y = keyboard_check(vk_down) - keyboard_check(vk_up);

// Comprimento do vetor
var len = point_distance(0, 0, move_x, move_y);

// Normalização
if (len > 0)
{
    move_x /= len;
    move_y /= len;
}

// Velocidade final
hsp = move_x * mov_speed;
vsp = move_y * mov_speed;

// Aplicar movimento
x += hsp;
y += vsp;

// Contador de invencibilidade após tomar dano
if (invencivel > 0)
{
    invencivel--;
}

// Morte do Neko
if (hp <= 0)
{
    instance_destroy();
	show_message("GAME OVER");
    game_restart();
}

