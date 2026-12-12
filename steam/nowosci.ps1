$ErrorActionPreference = 'Stop'
$appid = 570
$data = Invoke-RestMethod -Uri "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=$appid&count=1&maxlength=300&feeds=steam_community_announcements" -UseBasicParsing -TimeoutSec 20
$news = $data.appnews.newsitems[0]
Write-Output "Tytul: $($news.title)"
Write-Output "Link: $($news.url)"
