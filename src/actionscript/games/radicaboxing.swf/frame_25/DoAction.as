stop();
if(level != 0)
{
   trainingMc._visible = false;
   pauseBtnPanel._visible = true;
}
else
{
   pauseBtnPanel._visible = false;
   pointsText._visible = false;
   livesCounter._visible = false;
   heroHeadFrame._visible = false;
   enemyHeadFrame._visible = false;
   heroFace._visible = false;
   enemyFace._visible = false;
   heroHpMeter._visible = false;
   enemyHpMeter._visible = false;
}
_quality = "BEST";
startNewRound();
testText.text += "xres" + System.capabilities.screenResolutionX + "\n";
testText.text += "yres" + System.capabilities.screenResolutionY + "\n";
initClickBackground();
