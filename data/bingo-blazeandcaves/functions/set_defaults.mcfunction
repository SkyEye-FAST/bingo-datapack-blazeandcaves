# Set up default settings (no announcements, no rewards) that work the best with bingo

# blazeandcave:config/item_rewards_off
scoreboard players set reward bac_settings 0

# blazeandcave:config/exp_rewards_off
scoreboard players set exp bac_settings 0

# blazeandcave:config/msg_set_off
scoreboard players set task bac_settings 0
scoreboard players set goal bac_settings 0
scoreboard players set challenge bac_settings 0
scoreboard players set super_challenge bac_settings 0
scoreboard players set milestone bac_settings 0

# Turn off announceAdvancements, as these messages are duplicated by blazeandcaves
execute in overworld run gamerule announceAdvancements false
execute in the_nether run gamerule announceAdvancements false
execute in the_end run gamerule announceAdvancements false
