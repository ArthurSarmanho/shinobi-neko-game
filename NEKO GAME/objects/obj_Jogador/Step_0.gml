// Velocidade
var mov_speed = 4;

// Iniciar ataque
if ((keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)) && !atacando)
{
    atacando = true;
    image_index = 0;

    var alvo = noone;

    switch (direcao)
    {
        case "down":
            sprite_index = spr_Jogador_Ataque_frontal;
            alvo = instance_place(x, y + 32, obj_Inimigo);
            break;

        case "up":
            sprite_index = spr_Jogador_Ataque_cima;
            alvo = instance_place(x, y - 32, obj_Inimigo);
            break;

        case "right":
            sprite_index = spr_Jogador_Ataque_direita;
            alvo = instance_place(x + 32, y, obj_Inimigo);
            break;

        case "left":
            sprite_index = spr_Jogador_Ataque_esquerda;
            alvo = instance_place(x - 32, y, obj_Inimigo);
            break;
    }

    if (alvo != noone)
    {
        alvo.hp -= 1;

        if (alvo.hp <= 0)
        {
            with (alvo)
            {
                instance_destroy();
            }
        }
    }
}

// Enquanto estiver atacando
if (atacando)
{
    if (image_index >= image_number - 1)
    {
        atacando = false;
    }

    exit;
}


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
// Aplicar movimento com colisão
if (!place_meeting(x + hsp, y, obj_colisao))
{
    x += hsp;
}

if (!place_meeting(x, y + vsp, obj_colisao))
{
    y += vsp;
}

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
        sprite_index = spr_Parado_Direita;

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

if (!venceu)
{
    tempo_sobrevivencia--;

    if (tempo_sobrevivencia <= 0)
    {
        venceu = true;

        show_message("VOCÊ VENCEU!");

        game_restart();
    }
}