stop();
if(_parent == undefined)
{
   this.gotoAndStop(30);
}
songInfo = _parent.getMessage("mg_mix8");
if(songInfo == undefined)
{
   songInfo = "Song Info:";
}
chooseSong = _parent.getMessage("mg_mix1");
if(chooseSong == undefined)
{
   chooseSong = "CHOOSE THE SONG";
}
chooseDifficulty = _parent.getMessage("mg_mix2");
if(chooseDifficulty == undefined)
{
   chooseDifficulty = "CHOOSE THE DIFFICULTY";
}
txtEasy = _parent.getMessage("mg_mix3");
if(txtEasy == undefined)
{
   txtEasy = "EASY";
}
txtMedium = _parent.getMessage("mg_mix4");
if(txtMedium == undefined)
{
   txtMedium = "MEDIUM";
}
txtHard = _parent.getMessage("mg_mix5");
if(txtHard == undefined)
{
   txtHard = "HARD";
}
txtExpert = _parent.getMessage("mg_mix6");
if(txtExpert == undefined)
{
   txtExpert = "EXPERT";
}
txtExtreme = _parent.getMessage("mg_mix7");
if(txtExtreme == undefined)
{
   txtExtreme = "EXTREME";
}
saveAndLoad();
init();
