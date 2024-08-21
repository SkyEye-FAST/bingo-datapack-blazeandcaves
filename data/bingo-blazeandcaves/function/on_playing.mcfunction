# Turn off announceAdvancements, as these messages are duplicated by blazeandcaves
gamerule announceAdvancements false

# Reset all known blazeandcaves advancements/scoreboards
# (the mod will take care of advancements, but not scoreboards or statistics...)
execute as @a run function blazeandcave:config/revoke_begin
