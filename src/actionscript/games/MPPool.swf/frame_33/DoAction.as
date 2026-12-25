function clickOnPlayAgain()
{
   if(waitingForOpponent == undefined)
   {
      attachMovie("waitingForOpponent", "waitingForOpponent", 20);
   }
   waitingForOpponent._visible = true;
   _nPlayerScore = 0;
   _nOppScore = 0;
}
stop();
for(var i in _root)
{
   if(typeof _root[i] == "movieclip" && _root[i] != GameOverScreen && _root[i] != waitingForOpponent && _root[i] != this)
   {
      if(_root[i] != "" && _root[i] != undefined)
      {
         _root[i].removeMovieClip();
      }
   }
}
GameOverScreen._x = 801;
GameOverScreen._y = 601;
waitingForOpponent._visible = false;
if(radicaReason == undefined)
{
   radicaReason = null;
}
_parent.gameOver(_nPlayerScore, _nOppScore, radicaReason);
