# BACAP 1.21.1 settings for competitive Bingo (Minecraft 26.3).

# blazeandcave:config/item_rewards_off
scoreboard players set reward bac_settings 0

# blazeandcave:config/exp_rewards_off
scoreboard players set exp bac_settings 0

# Trophy items and optional bonus rewards also affect the match economy.
scoreboard players set trophy bac_settings 0
scoreboard players set extra_reward bac_settings 0
scoreboard players set extra_trophy bac_settings 0
scoreboard players set intro_msg bac_settings 0

# blazeandcave:config/msg_set_off
scoreboard players set task bac_settings 0
scoreboard players set goal bac_settings 0
scoreboard players set challenge bac_settings 0
scoreboard players set super_challenge bac_settings 0
scoreboard players set milestone bac_settings 0
scoreboard players set hidden bac_settings 0
scoreboard players set advancement_legend bac_settings 0

# Use Minecraft's advancement announcements alongside Bingo's scoring messages.
execute in minecraft:overworld run gamerule minecraft:show_advancement_messages true
execute in minecraft:the_nether run gamerule minecraft:show_advancement_messages true
execute in minecraft:the_end run gamerule minecraft:show_advancement_messages true
