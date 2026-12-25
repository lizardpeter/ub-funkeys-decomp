globalSound = new Sound(this);
globalSound.attachSound();
txtScore = _parent.getMessage("score");
if(txtScore == undefined)
{
   txtScore = "SCORE";
}
spaceTxt = _parent.getMessage("mg_mix26");
if(spaceTxt == undefined)
{
   spaceTxt = "space \n bar";
}
