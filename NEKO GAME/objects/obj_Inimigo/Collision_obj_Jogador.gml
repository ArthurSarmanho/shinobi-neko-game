if (!atacando)
{
    atacando = true;
    image_index = 0;

    var dir = point_direction(x, y, other.x, other.y);

    if (abs(cos(dir * pi / 180)) > abs(sin(dir * pi / 180)))
    {
        if (cos(dir * pi / 180) > 0)
            sprite_index = spr_ataque_rato_direita;
        else
            sprite_index = spr_ataque_rato_esquerda;
    }
    else
    {
        if (sin(dir * pi / 180) > 0)
            sprite_index = spr_ataque_rato_frontal;
        else
            sprite_index = spr_ataque_rato_cima;
    }
}

if (other.invencivel <= 0)
{
    other.hp -= 1;
    other.invencivel = 90;
}