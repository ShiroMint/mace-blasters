# Esta función es la que gestiona todo el comienzo del juego, se encarga de equilibrar las partidas, de avisar si los equipos están desvalanceados y de que gente sin equipo no pueda comenzar la partida.
# This function is the one that manages the whole start of the game, it is in charge of balancing the games, of warning if the teams are out of balance and that people without equipment cannot start the game.
execute store result score #count players if entity @a
scoreboard players set control mace_blasters 0

execute store result score score.team_spark mace_blasters if entity @a[team=team.spark]
execute store result score score.team_sky mace_blasters if entity @a[team=team.sky]

execute unless score score.team_sky mace_blasters = team_size mace_blasters run scoreboard players set control mace_blasters 1
execute unless score score.team_spark mace_blasters = team_size mace_blasters run scoreboard players set control mace_blasters 1

execute unless entity @a run scoreboard players set control mace_blasters 2

## TODO: ARREGLAR TRANSLATIONS.
# 2p, 3p, ...
execute if score #count players matches 2.. if score in_game mace_blasters matches 0 if score control mace_blasters matches 0 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.verify_start","with":[{"translate":"message.verify_start.1","color":"light_purple",bold:false},{"translate":"message.verify_start.2","color":"light_purple", bold: false},{"click_event":{"action":"run_command","command":"trigger trigger.force.start_minigame set 1"}]}]
execute if score #count players matches 2.. if score control mace_blasters matches 1 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.unbalanced","with":[{"translate":"message.unbalanced.1","color":"dark_red",bold:false},{"translate":"message.unbalanced.2", "color": "light_purple", bold: false},{"click_event":{"action":"run_command","command":"trigger trigger.force.start_minigame set 1"}]}]
execute if score #count players matches 2.. if score control mace_blasters matches 2 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.unbalanced","with":[{"translate":"message.unbalanced.1","color":"dark_red",bold:false},{"translate":"message.unbalanced.2", "color": "light_purple", bold: false},{"click_event":{"action":"run_command","command":"trigger trigger.force.start_minigame set 1"}]}]

# 1p
execute as @s[team=team.spark] if score #count players matches 1 if score in_game mace_blasters matches 0 if score control mace_blasters matches 0 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.verify_start","with":[{"translate":"message.verify_start.1","color":"light_purple",bold:false},{"translate":"message.verify_start.2","color":"light_purple", bold: false},{"click_event":{"action":"run_command","command":"trigger trigger.force.start_minigame set 1"}]}]
execute as @s[team=team.sky] if score #count players matches 1 if score in_game mace_blasters matches 0 if score control mace_blasters matches 0 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.verify_start","with":[{"translate":"message.verify_start.1","color":"light_purple",bold:false},{"translate":"message.verify_start.2","color":"light_purple", bold: false},{"click_event":{"action":"run_command","command":"trigger trigger.force.start_minigame set 1"}]}]
execute as @s[team=team.lobby] if score in_game mace_blasters matches 0 if score control mace_blasters matches 0 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.no_team","color":"red","bold":true }]

execute as @s[team=team.spark] if score #count players matches 1 if score control mace_blasters matches 1 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.unbalanced","with":[{"translate":"message.unbalanced.1","color":"dark_red",bold:false},{"translate":"message.unbalanced.2", "color": "light_purple", bold: false},{"click_event":{"action":"run_command","command":"trigger trigger.force.start_minigame set 1"}]}]
execute as @s[team=team.sky] if score #count players matches 1 if score control mace_blasters matches 1 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.unbalanced","with":[{"translate":"message.unbalanced.1","color":"dark_red",bold:false},{"translate":"message.unbalanced.2", "color": "light_purple", bold: false},{"click_event":{"action":"run_command","command":"trigger trigger.force.start_minigame set 1"}]}]
execute as @s[team=team.lobby] if score control mace_blasters matches 1 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.no_team","color":"red","bold":true }]

execute as @s[team=team.spark] if score #count players matches 1 if score control mace_blasters matches 2 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.unbalanced","with":[{"translate":"message.unbalanced.1","color":"dark_red",bold:false},{"translate":"message.unbalanced.2", "color": "light_purple", bold: false},{"click_event":{"action":"run_command","command":"trigger trigger.force.start_minigame set 1"}]}]
execute as @s[team=team.sky] if score #count players matches 1 if score control mace_blasters matches 2 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.unbalanced","with":[{"translate":"message.unbalanced.1","color":"dark_red",bold:false},{"translate":"message.unbalanced.2", "color": "light_purple", bold: false},{"click_event":{"action":"run_command","command":"trigger trigger.force.start_minigame set 1"}]}]
execute as @s[team=team.lobby] if score control mace_blasters matches 2 run tellraw @s [{fallback:{"translate":"warning.resourcepack_not_found"}, "translate":"message.no_team","color":"red","bold":true }]