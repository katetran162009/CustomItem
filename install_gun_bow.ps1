# ============================================================
#  Gun Bow Datapack Installer (Windows / PowerShell)
#  Day la script TU TAO datapack gun_bow tren may cua ban.
#  Cach dung:
#   1) Ctrl+C copy toan bo noi dung file nay
#   2) Luu thanh file: install_gun_bow.ps1 (notepad -> Save As -> All files)
#   3) Nhan phai file -> "Run with PowerShell" (hoac mo PowerShell:
#      powershell -ExecutionPolicy Bypass -File install_gun_bow.ps1)
#  Mac dinh cai vao: %APPDATA%\Fork\servers\uia\inv\datapacks
#  Co the truyen duong dan khac:  .\install_gun_bow.ps1 "D:\server\inv\datapacks"
# ============================================================

param(
    [string]$DatapacksDir = "$env:APPDATA\Fork\servers\uia\inv\datapacks"
)

$ErrorActionPreference = "Stop"
$PackDir = Join-Path $DatapacksDir "gun_bow"
$DataDir = Join-Path $PackDir "data\gun_bow"

Write-Host "==> Datapacks dir: $DatapacksDir" -ForegroundColor Cyan
Write-Host "==> Creating: $PackDir"

New-Item -ItemType Directory -Force -Path (Join-Path $DataDir "advancement") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $DataDir "function")   | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $DataDir "tags\function") | Out-Null

# ---------- pack.mcmeta ----------
$pack_mcmeta = @'
{
  "pack": {
    "pack_format": 75,
    "supported_formats": [42, 88],
    "description": "Gun Bow - Giu chuot phai de ban lien tuc"
  }
}
'@
Set-Content -Path (Join-Path $PackDir "pack.mcmeta") -Value $pack_mcmeta -Encoding UTF8

# ---------- README.md ----------
$README = @'
# Gun Bow Datapack

1. Cai dat: script tu tao datapack tai <world>\datapacks\gun_bow
2. Khoi dong lai server
3. /reload
4. /datapack list  (phai thay [file/gun_bow] [enabled])
5. /function gun_bow:give  -> nhan Gun Bow
6. Giu chuot phai = ban lien tuc 5 vien/giay

Chinh nhanh:
- Toc do dan: sửa 2.5 -> 5.0 trong tick.mcfunction (4 dong "tp @s ^ ^ ^2.5")
- Nhip ban: "scoreboard players add @s gun_bow_next 4" -> 2 (10 vien/s) or 10 (2 vien/s)
- Damage: 20.0 (headshot) / 6.0 (than) trong tick.mcfunction
'@
Set-Content -Path (Join-Path $PackDir "README.md") -Value $README -Encoding UTF8

# ---------- tags/function/load.json ----------
$load_tag = @'
{
  "values": [
    "gun_bow:load"
  ]
}
'@
Set-Content -Path (Join-Path $DataDir "tags\function\load.json") -Value $load_tag -Encoding UTF8

# ---------- tags/function/tick.json ----------
$tick_tag = @'
{
  "values": [
    "gun_bow:tick"
  ]
}
'@
Set-Content -Path (Join-Path $DataDir "tags\function\tick.json") -Value $tick_tag -Encoding UTF8

# ---------- advancement/using.json ----------
$using = @'
{
  "criteria": {
    "using": {
      "trigger": "minecraft:using_item",
      "conditions": {
        "item": {
          "predicates": {
            "minecraft:custom_data": "{gun_bow_item:1b}"
          }
        }
      }
    }
  },
  "rewards": {
    "function": "gun_bow:fire"
  }
}
'@
Set-Content -Path (Join-Path $DataDir "advancement\using.json") -Value $using -Encoding UTF8

# ---------- function/load.mcfunction ----------
$load = @'
# Gun Bow - LOAD
scoreboard objectives add gun_bow_now dummy
scoreboard objectives add gun_bow_next dummy
'@
Set-Content -Path (Join-Path $DataDir "function\load.mcfunction") -Value $load -Encoding UTF8

# ---------- function/fire.mcfunction ----------
$fire = @'
# Gun Bow - FIRE (moi tick khi dang giu chuot phai)
execute store result score @s gun_bow_now run time query gametime
execute if score @s gun_bow_now >= @s gun_bow_next run function gun_bow:shoot
advancement revoke @s only gun_bow:using
'@
Set-Content -Path (Join-Path $DataDir "function\fire.mcfunction") -Value $fire -Encoding UTF8

# ---------- function/shoot.mcfunction ----------
$shoot = @'
# Gun Bow - SHOOT (ban 1 vien, @s = nguoi dang giu chuot phai)
execute store result score @s gun_bow_next run time query gametime
scoreboard players add @s gun_bow_next 4
execute at @s anchored eyes positioned ^ ^ ^1 run summon minecraft:arrow ~ ~ ~ {Motion:[0.0,0.0,0.0],NoGravity:1b,Pickup:0b,Tags:["gun_bullet"]}
execute at @s anchored eyes positioned ^ ^ ^1 run data modify entity @e[type=minecraft:arrow,tag=gun_bullet,distance=..3,limit=1,sort=nearest] Rotation set from entity @s Rotation
playsound minecraft:entity.arrow.shoot hostile @s ~ ~ ~ 1 1.6
particle minecraft:smoke ~ ~1.2 ~ 0.15 0.15 0.15 0.02 5
'@
Set-Content -Path (Join-Path $DataDir "function\shoot.mcfunction") -Value $shoot -Encoding UTF8

# ---------- function/tick.mcfunction ----------
$tick = @'
# Gun Bow - TICK (chay moi tick: di chuyen dan + va cham)
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s run tp @s ^ ^ ^2.5
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:void_air run kill @s
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s if entity @p[distance=..2,dx=0,dy=0,dz=0] positioned ~ ~0.7 ~ unless entity @p[distance=..2,dx=0,dy=0,dz=0] run tag @s add gun_headshot
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_headshot] at @s run damage @p[distance=..2,dx=0,dy=0,dz=0] 20.0 minecraft:arrow by @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_headshot] run kill @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=!gun_headshot] at @s if entity @p[distance=..2,dx=0,dy=0,dz=0] positioned ~ ~0.7 ~ if entity @p[distance=..2,dx=0,dy=0,dz=0] run tag @s add gun_body
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_body] at @s run damage @p[distance=..2,dx=0,dy=0,dz=0] 6.0 minecraft:arrow by @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_body] run kill @s
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s run tp @s ^ ^ ^2.5
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:void_air run kill @s
execute as @e[type=minecraft:arrow,tag=gun_bullet] at @s if entity @p[distance=..2,dx=0,dy=0,dz=0] positioned ~ ~0.7 ~ unless entity @p[distance=..2,dx=0,dy=0,dz=0] run tag @s add gun_headshot
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_headshot] at @s run damage @p[distance=..2,dx=0,dy=0,dz=0] 20.0 minecraft:arrow by @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_headshot] run kill @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=!gun_headshot] at @s if entity @p[distance=..2,dx=0,dy=0,dz=0] positioned ~ ~0.7 ~ if entity @p[distance=..2,dx=0,dy=0,dz=0] run tag @s add gun_body
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_body] at @s run damage @p[distance=..2,dx=0,dy=0,dz=0] 6.0 minecraft:arrow by @s
execute as @e[type=minecraft:arrow,tag=gun_bullet,tag=gun_body] run kill @s
'@
Set-Content -Path (Join-Path $DataDir "function\tick.mcfunction") -Value $tick -Encoding UTF8

# ---------- function/give.mcfunction ----------
$give = @'
# Gun Bow - GIVE
give @s carrot_on_a_stick[minecraft:custom_data={gun_bow_item:1b},minecraft:food={nutrition:0,saturation:0.0f,eat_seconds:2147483648f,can_always_eat:true,animation:"none"},minecraft:custom_name='{"text":"Gun Bow","color":"dark_red","bold":true}',minecraft:enchantment_glint_override=true,minecraft:custom_model_data=1] 1
'@
Set-Content -Path (Join-Path $DataDir "function\give.mcfunction") -Value $give -Encoding UTF8

Write-Host ""
Write-Host "==> DONE! Datapack da duoc tao tai:" -ForegroundColor Green
Write-Host "    $PackDir" -ForegroundColor Green
Write-Host ""
Write-Host "Buoc tiep theo:" -ForegroundColor Yellow
Write-Host "  1. Khoi dong lai server"
Write-Host "  2. /reload"
Write-Host "  3. /datapack list   (phai thay [file/gun_bow] [enabled])"
Write-Host "  4. /function gun_bow:give   -> nhan Gun Bow"
Read-Host "Nhan Enter de dong..."
