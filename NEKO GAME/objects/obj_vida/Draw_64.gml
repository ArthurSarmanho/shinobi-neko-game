var jogador = instance_find(obj_Jogador, 0);

if (jogador != noone)
{
    for (var i = 0; i < jogador.hp_max; i++)
    {
        if (i < jogador.hp)
        {
            draw_sprite(spr_vida, 0, 20 + i * 20, 20);
        }
        else
        {
            draw_sprite(spr_vida_vazia, 0, 20 + i * 20, 20);
        }
    }
}