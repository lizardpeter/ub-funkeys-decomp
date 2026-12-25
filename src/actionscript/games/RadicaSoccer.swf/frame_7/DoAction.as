stop();
backGround.backGround.cas._visible = false;
var chanceToSave = 7;
if(gameType == "multi")
{
   lastPlayedCharacter = cGamePlugin._iShooseCharacter;
   serverParseSelected(cGamePlugin._iShooseCharacter, 1);
}
else
{
   var randomPlayer;
   if(lastPlayedCharacter == -1)
   {
      randomPlayer = random(2);
   }
   else
   {
      randomPlayer = (lastPlayedCharacter + 1) % 2;
   }
   lastPlayedCharacter = randomPlayer;
   serverParseSelected(randomPlayer, 1);
   chanceToSave = 5 + random(4);
}
_root.frameMc.radHead1.gotoAndStop(_sUserHead);
_root.frameMc.radHead2.gotoAndStop(_sOppHead);
_root.frameMc._visible = true;
_root.cutFunkeyName(_root.frameMc._sUserName_txt, _sUserName);
_root.cutFunkeyName(_root.frameMc._sOpponentName_txt, _sOpponentName);
