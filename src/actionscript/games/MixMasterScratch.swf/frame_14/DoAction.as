stop();
txtCombo = _parent.getMessage("mg_mix24");
if(txtCombo == undefined)
{
   txtCombo = "COMBO";
}
txtScore = _parent.getMessage("score");
if(txtScore == undefined)
{
   txtScore = "SCORE";
}
txtMiss = _parent.getMessage("miss");
if(txtMiss == undefined)
{
   txtMiss = "MISS";
}
txtPoor = _parent.getMessage("poor");
if(txtPoor == undefined)
{
   txtPoor = "POOR";
}
txtAlmost = _parent.getMessage("almost");
if(txtAlmost == undefined)
{
   txtAlmost = "ALMOST";
}
txtGood = _parent.getMessage("good");
if(txtGood == undefined)
{
   txtGood = "GOOD";
}
txtGreat = _parent.getMessage("great");
if(txtGreat == undefined)
{
   txtGreat = "GREAT";
}
txtPerfect = _parent.getMessage("perfect");
if(txtPerfect == undefined)
{
   txtPerfect = "PERFECT";
}
txtMaxCombos = _parent.getMessage("mg_mix25");
if(txtMaxCombos == undefined)
{
   txtMaxCombos = "MAX COMBOS";
}
myintro.stop();
sndIntro.stop();
startGame();
