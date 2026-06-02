if (atacando)
{
    speed = 0;

    if (image_index >= image_number - 1)
    {
        atacando = false;
    }

    exit;
}



var dist = point_distance(x, y, obj_Jogador.x, obj_Jogador.y);

if (dist > 0)
{
    var dir = point_direction(x, y, obj_Jogador.x, obj_Jogador.y);

    speed = 2.5;
    direction = dir;

    if (abs(cos(dir * pi / 180)) > abs(sin(dir * pi / 180)))
    {
        if (cos(dir * pi / 180) > 0)
            sprite_index = spr_Inimigo_direita;
        else
            sprite_index = spr_Inimigo_esquerda;
    }
    else
    {
        if (sin(dir * pi / 180) > 0)
            sprite_index = spr_Inimigo_costa;
        else
            sprite_index = spr_Inimigo_frontal;
    }
}

if (hp <= 0)
{
    instance_destroy();
}