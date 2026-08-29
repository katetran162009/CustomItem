# ============================================================
# Gun Bow Datapack - SHOOT (ban 1 vien)
# Duoc goi tu fire.mcfunction khi het cooldown 4 tick.
# @s = nguoi dang giu chuot phai.
# ============================================================
# Dat moc thoi gian tiep theo (hien tai + 4 tick)
execute store result score @s gun_bow_next run time query gametime
scoreboard players add @s gun_bow_next 4

# 1) Trieu hoi dan ngay tai tam mat, cach 1 block phia truoc
execute at @s anchored eyes positioned ^ ^ ^1 run summon minecraft:arrow ~ ~ ~ {Motion:[0.0,0.0,0.0],NoGravity:1b,Pickup:0b,Tags:["gun_bullet"]}

# 2) Ghi huong nhin cua nguoi choi vao dan -> dan bay thang noi dang ngam
execute at @s anchored eyes positioned ^ ^ ^1 run data modify entity @e[type=minecraft:arrow,tag=gun_bullet,distance=..3,limit=1,sort=nearest] Rotation set from entity @s Rotation

# 3) Am thanh + khoi dau not
playsound minecraft:entity.arrow.shoot hostile @s ~ ~ ~ 1 1.6
particle minecraft:smoke ~ ~1.2 ~ 0.15 0.15 0.15 0.02 5
