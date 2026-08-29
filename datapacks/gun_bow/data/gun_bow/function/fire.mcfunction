# ============================================================
# Gun Bow Datapack - FIRE
# Duoc goi MOI TICK (20 lan/giay) khi nguoi choi DANG GIU CHUOT
# PHAI voi Gun Bow (advancement minecraft:using_item).
# Gioi han bang scoreboard: chi ban khi du 4 tick -> 5 vien/giay.
# Sau do thu hoi advancement de tick tiep theo lai kich hoat.
# ============================================================
execute store result score @s gun_bow_now run time query gametime
execute if score @s gun_bow_now >= @s gun_bow_next run function gun_bow:shoot
advancement revoke @s only gun_bow:using
