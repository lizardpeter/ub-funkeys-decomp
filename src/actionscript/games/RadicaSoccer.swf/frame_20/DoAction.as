stop();
roundNumber = 0;
radicaPlayAgain = true;
userScoreShow = 0;
opponentScoreShow = 0;
userScore = 0;
opponentScore = 0;
if(!blnPracticeSave)
{
   Net._visible = false;
   Net2._visible = false;
   goalBar._visible = false;
   back._visible = false;
}
else
{
   mouseSpinTarget._visible = false;
   backGround.backGround.goal._visible = false;
   backGround.backGround.cas._visible = false;
   backGround.backGround.Net._visible = false;
   backGround.backGround.metka1._visible = true;
   backGround.backGround.metka._visible = false;
   backGround.backGround.CasAttr._visible = false;
}
clearInterval(interval);
_root.frameMc.gotoAndPlay(2);
_root.frameMc.radHead1.gotoAndStop(_sUserHead);
_root.frameMc.radHead2.gotoAndStop(_sOppHead);
_root.cutFunkeyName(_root.frameMc._sUserName_txt, _sUserName);
_root.cutFunkeyName(_root.frameMc._sOpponentName_txt, _sOpponentName);
_root.frameMc._visible = true;
clearInterval(interval);
missMsg.swapDepths(100000);
goalMsg.swapDepths(100001);
_parent.gameStart(true);
