function gamePause(flag)
{
   if(windowOpen)
   {
      return undefined;
   }
   if(flag == true)
   {
      trace("pause");
      myPause = true;
      Game.bln_pause_game = true;
      timer.stopTimer();
   }
   else
   {
      myPause = false;
      Game.bln_pause_game = false;
      timer.startTimer();
   }
}
txtBonus = _parent.getMessage("mg_fish2");
if(txtBonus == undefined)
{
   txtBonus = "YOU EARNED A 10,000 \n FISHING BONUS";
}
txtCongrats = _parent.getMessage("mg_congrat");
if(txtCongrats == undefined)
{
   txtCongrats = "CONRATULATIONS";
}
txtGameOver = _parent.getMessage("mg_over");
if(txtGameOver == undefined)
{
   txtGameOver = "GAME OVER";
}
txtAway = _parent.getMessage("mg_fish1");
if(txtAway == undefined)
{
   txtAway = "HE GOT AWAY";
}
txtOK = _parent.getMessage("label_ok");
if(txtOK == undefined)
{
   txtOK = "OK";
}
