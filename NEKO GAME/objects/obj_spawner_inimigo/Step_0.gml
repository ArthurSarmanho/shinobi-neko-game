spawn_timer--;

if (spawn_timer <= 0)
{
    if (instance_number(obj_Inimigo) < 8)
    {
        var inimigo = instance_create_depth(x, y, -100, obj_Inimigo);

        inimigo.visible = true;
        inimigo.sprite_index = spr_Inimigo_direita;
    }

    spawn_timer = spawn_delay;
}