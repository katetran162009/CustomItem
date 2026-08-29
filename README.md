# Gun Bow Datapack 🏹🔫

Datapack bổ trợ cho item Gun Bow của SimpleItemGenerator — cung cấp cơ chế
GIỮ CHUỘT PHẢI = BẮN LIÊN TỤC 5 VIÊNGIÂY mà SimpleItemGenerator không làm được,
đồng thời đảm bảo đạn luôn di chuyển (engine chạy bằng tick function của datapack).

## Cài đặt

1. Copy nguyên thư mục `gun_bow` vào thư mục `datapacks` của world
   `...worlddatapacksgun_bow`
2. Trong game (OP) `reload` hoặc `datapack enable filegun_bow`
3. Nhận item `function gun_bowgive`

 Nếu báo pack format cũ mở `pack.mcmeta` sửa `pack_format` theo bảng
 1.21.2–1.21.3 = 42  1.21.4 = 46  1.21.5 = 55  1.21.6 = 63  1.21.7+ = 64+
 (file đã kèm `supported_formats` 42–88 nên thường không cần sửa)

## Yêu cầu

- MinecraftPaper 1.21.2+ (component `animation none` của food)
- Chỉ cần damage (1.19.4+), hiện có sẵn

## Cách hoạt động

 File  Vai trò 
------
 `advancementusing.json`  Bắt sự kiện `minecraftusing_item` — chạy mỗi tick khi đang giữ chuột phải cầm Gun Bow 
 `functionfire.mcfunction`  Giới hạn 4 ticklần bắn → 5 viêngiây; thu hồi advancement để lặp lại 
 `functionshoot.mcfunction`  Triệu hồi đạn thẳng 100 blockgiây theo hướng nhìn 
 `functiontick.mcfunction`  Engine di chuyển đạn mỗi tick + headshot 20 HP  thân 6 HP, không trúng người bắn 
 `functiongive.mcfunction`  Cho item (carrot_on_a_stick, không animation, không mất item) 
 `functionload.mcfunction`  Tạo scoreboard giới hạn nhịp bắn 

## Chỉnh nhanh

- Tốc độ đạn trong `tick.mcfunction`, sửa cả 4 dòng `tp @s ^ ^ ^2.5`
  → `5.0` (= 200 blocks)
- Nhịp bắn trong `shoot.mcfunction`, `scoreboard players add @s gun_bow_next 4`
  → `2` (10 viêns) hoặc `10` (2 viêns)
- Damage sửa `20.0` (headshot) và `6.0` (thân) trong `tick.mcfunction`
- 
