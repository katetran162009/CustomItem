# ============================================================
# Gun Bow Datapack - GIVE
# Nhan item Gun Bow. Chay: /function gun_bow:give
# Item la CARROT_ON_A_STICK + component food (animation:none,
# eat_seconds cuc lon) nen:
#   - KHONG co animation / khong keo cung
#   - GIU CHUOT PHAI -> advancement minecraft:using_item goi fire.mcfunction
#     moi tick => ban lien tuc 5 vien/giay
#   - item khong bi an mat (eat_seconds khong bao gio het)
# Yeu cau Minecraft 1.21.2+ (component animation: "none").
# ============================================================
give @s carrot_on_a_stick[minecraft:custom_data={gun_bow_item:1b},minecraft:food={nutrition:0,saturation:0.0f,eat_seconds:2147483648f,can_always_eat:true,animation:"none"},minecraft:custom_name='{"text":"Gun Bow","color":"dark_red","bold":true}',minecraft:enchantment_glint_override=true,minecraft:custom_model_data=1] 1
