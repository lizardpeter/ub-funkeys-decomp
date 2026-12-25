stop();
radicaPlayAgain = false;
if(!blnPracticeSave)
{
   Net._visible = false;
   Net2._visible = false;
   goalBar._visible = false;
   back._visible = false;
}
else
{
   backGround.backGround.gotoAndStop(2);
   mouseSpinTarget._visible = false;
   backGround.backGround.goal._visible = false;
   backGround.backGround.cas._visible = false;
   backGround.backGround.Net._visible = false;
   backGround.backGround.metka1._visible = true;
   backGround.backGround.metka._visible = false;
   backGround.backGround.CasAttr._visible = false;
}
clearInterval(interval);
_root.frameMc.gotoAndStop(2);
if(!radicaGameStarted)
{
   _parent.setChatBubbleCrds({x: 32, y: 555}, {x: 550, y: 555});
   _parent.gameStart(true);
   initSounds();
   radicaGameStarted = true;
}
else
{
   CLogger.trace("SOCCER :: scoreMyToSet " + scoreMyToSet + "  " + scoreOppToSet);
   userScoreShow = scoreMyToSet;
   opponentScoreShow = scoreOppToSet;
   if(gameType == "single" && blnPracticeSave)
   {
      henryScore = scoreOppToSet;
      casScore = scoreMyToSet;
   }
   if(gameType == "single" && !blnPracticeSave)
   {
      henryScore = scoreMyToSet;
      casScore = scoreOppToSet;
   }
}
