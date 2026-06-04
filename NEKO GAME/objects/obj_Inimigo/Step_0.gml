if (atacando)
{
    speed = 0;

    if (image_index >= image_number - 1)
    {
        atacando = false;
    }

    exit;
}

var jogador = instance_find(obj_Jogador, 0);

if (jogador != noone)
{
    var alvo_x = jogador.x + offset_x;
    var alvo_y = jogador.y + offset_y;

    var dist = point_distance(x, y, alvo_x, alvo_y);

    if (dist > 8)
    {
        var dir = point_direction(x, y, alvo_x, alvo_y);

        var hsp = lengthdir_x(move_speed, dir);
        var vsp = lengthdir_y(move_speed, dir);

        // Movimento com colisão
        if (!place_meeting(x + hsp, y, obj_colisao))
        {
            x += hsp;
        }

        if (!place_meeting(x, y + vsp, obj_colisao))
        {
            y += vsp;
        }

        // Troca de sprite conforme direção
        if (abs(hsp) > abs(vsp))
        {
            if (hsp > 0)
                sprite_index = spr_Inimigo_direita;
            else
                sprite_index = spr_Inimigo_esquerda;
        }
        else
        {
            if (vsp > 0)
                sprite_index = spr_Inimigo_costa;
            else
                sprite_index = spr_Inimigo_frontal;
        }
    }
}

if (hp <= 0)
{
    instance_destroy();
}