//Pisca quando toma dano
if (invencivel <= 0 || floor(invencivel / 5) mod 2 == 0)
{
    draw_self();
}