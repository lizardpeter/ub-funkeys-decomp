stop();
if(level != 0 || _nGameMode == 1)
{
   trainingMc._visible = false;
   pauseBtnPanel._visible = true;
   heroFace._visible = true;
   enemyFace._visible = true;
   enemyMc._visible = true;
   mcPower._visible = true;
   heroHpMeter._visible = true;
   enemyHpMeter._visible = true;
   tfOpponentName._visible = true;
   tfHeroName._visible = true;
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
   enemyMc._visible = true;
   livesCounterAdd._visible = false;
}
if(_nGameMode == 0)
{
   mcPower._visible = false;
   startNewRound();
   _parent.gameStart();
}
mcWaitingForResponse._x = 1000;
initClickBackground();
var i = 0;
while(i < _aIdFaces.length)
{
   if(_sUserAvatar == _aIdFaces[i])
   {
      heroFace.gotoAndStop(_sUserAvatar);
   }
   if(_sOpponentAvatar == _aIdFaces[i])
   {
      enemyFace.gotoAndStop(_sOpponentAvatar);
   }
   i++;
}
