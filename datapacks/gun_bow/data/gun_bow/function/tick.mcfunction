# ============================================================
# Gun Bow Datapack - TICK (chay moi tick, dam bao dan LUON di chuyen)
# Di chuyen dan thang 2 x 2.5 block moi tick = 100 block/giay,
# kiem tra vung block / headshot / trung than, chong trung nguoi ban
# (dan duoc teleport 2.5 block TRUOC khi check, nen nguoi ban da cach xa).
# ============================================================

# ---------- BUOC 1: dan tien 2.5 block ----------
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s run tp @s ^ ^ ^2.5
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:void_air run kill @s
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s if entity @p[distance=..2,dx=0,dy=0,dz=0] positioned ~ ~0.7 ~ unless entity @p[distance=..2,dx=0,dy=0,dz=0] run tag @s add gun_headshot
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_headshot] at @s run damage @p[distance=..2,dx=0,dy=0,dz=0] 20.0 minecraft:arrow by @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_headshot] run kill @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=!gun_headshot] at @s if entity @p[distance=..2,dx=0,dy=0,dz=0] positioned ~ ~0.7 ~ if entity @p[distance=..2,dx=0,dy=0,dz=0] run tag @s add gun_body
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_body] at @s run damage @p[distance=..2,dx=0,dy=0,dz=0] 6.0 minecraft:arrow by @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_body] run kill @s

# ---------- BUOC 2: dan tien them 2.5 block ----------
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s run tp @s ^ ^ ^2.5
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:void_air run kill @s
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s if entity @p[distance=..2,dx=0,dy=0,dz=0] positioned ~ ~0.7 ~ unless entity @p[distance=..2,dx=0,dy=0,dz=0] run tag @s add gun_headshot
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_headshot] at @s run damage @p[distance=..2,dx=0,dy=0,dz=0] 20.0 minecraft:arrow by @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_headshot] run kill @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=!gun_headshot] at @s if entity @p[distance=..2,dx=0,dy=0,dz=0] positioned ~ ~0.7 ~ if entity @p[distance=..2,dx=0,dy=0,dz=0] run tag @s add gun_body
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_body] at @s run damage @p[distance=..2,dx=0,dy=0,dz=0] 6.0 minecraft:arrow by @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_body] run kill @s
