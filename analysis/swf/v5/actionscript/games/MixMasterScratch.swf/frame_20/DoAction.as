stop();
trace(points);
trace(maxCombos);
myintro.start();
sndIntro.start(0,999);
var totalBeats = 0;
count = 0;
while(count < skillNames.length)
{
   eval(skillNames[count] + "Text").text = numSkillSuccess[count];
   totalBeats += numSkillSuccess[count];
   count++;
}
trace(Math.floor((numSkillSuccess[4] + numSkillSuccess[5]) * 7 / totalBeats));
rankPresentor.gotoAndStop(Math.floor((numSkillSuccess[4] + numSkillSuccess[5]) * 7 / totalBeats));
txtScore = _parent.getMessage("score");
if(txtScore == undefined)
{
   txtScore = "SCORE";
}
txtMaxCombos = _parent.getMessage("mg_mix25");
if(txtMaxCombos == undefined)
{
   txtMaxCombos = "MAX COMBOS";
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
