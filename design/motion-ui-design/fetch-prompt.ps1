param($slug)
$r = Invoke-WebRequest -Uri 'https://mjofeydconwqhnyyylsd.supabase.co/functions/v1/get-prompt' -Method POST -Headers @{'apikey'='sb_publishable_m58T-CGj4u5RoaWo2-1ILw_meZ7yjDk';'Content-Type'='application/json'} -Body ('{"prompt_id":"' + $slug + '"}') -UseBasicParsing
if ($r.StatusCode -eq 200) {
    $j = $r.Content | ConvertFrom-Json
    $out = "PROMPT_TEXT:" + ($j.prompt_text -replace "`n"," ")
    $out + "`nLEN:" + $j.prompt_text.Length
} else {
    "ERROR:" + $r.Content
}
