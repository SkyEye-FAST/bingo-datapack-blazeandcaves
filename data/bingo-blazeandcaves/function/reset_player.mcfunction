# Also clear BACAP's per-player advancement count and first-completion counts.
function blazeandcave:config/revoke_begin
scoreboard players reset @s bac_advancements_points
