// Velocidade
var mov_speed = 4;

// Entrada
var move_x =
    keyboard_check(vk_right) +
    keyboard_check(ord("D")) -
    keyboard_check(vk_left) -
    keyboard_check(ord("A"));
//nplemente para o Personagem andar também com ADWS sem remover o direcional das setas
var move_y =
    keyboard_check(vk_down) +
    keyboard_check(ord("S")) -
    keyboard_check(vk_up) -
    keyboard_check(ord("W"));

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

// Troca a sprite conforme a direção

if (move_x > 0)
{
    direcao = "right";
    sprite_index = spr_Jogador_direita;
}

if (move_x < 0)
{
    direcao = "left";
    sprite_index = spr_Jogador_esquerda;
}

if (move_y > 0)
{
    direcao = "down";
    sprite_index = spr_Jogador_frontal;
}

if (move_y < 0)
{
    direcao = "up";
    sprite_index = spr_Jogador_costa;
}

if (move_x == 0 && move_y == 0)
{
    if (direcao == "right")
        sprite_index = spr_Parado_Esquerda;

    if (direcao == "left")
        sprite_index = spr_Parado_Direita

    if (direcao == "down")
        sprite_index = spr_Parado_Frontal;

    if (direcao == "up")
        sprite_index = spr_Parado_Costa;
}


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

