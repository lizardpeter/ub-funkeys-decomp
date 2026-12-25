function GameOverServerSubmit(winID, LT)
{
   removeMovieClip(mes);
   endgame = true;
   ENGLISH.Helper.Point_Eng.gotoAndStop(1);
   vector.cue.onPress = null;
   vector.cue.onRelease = null;
   vector.cue.onReleaseOutside = null;
   _b[1].onPress = null;
   _b[1].onRelease = null;
   _b[1].onReleaseOutside = null;
   removeMovieClip(vector);
   CueIsDown = false;
   CueBallIsDown = false;
   if(LT == 1)
   {
      GameOverMes = attachMovie("mcGameOverMessage", "mcGameOverMessage", 1000000);
      GameOverMes._x = 360;
      GameOverMes._y = 250;
      if(winID == 0)
      {
         GameOverMes.MESNANE.text = "GAME OVER";
      }
      if(this.oPlayer.nUserId == winID)
      {
         GameOverMes.TEXTNAME.text = "Game over,\n";
         GameOverMes.TEXTNAME.text += oPlayer.getName();
         GameOverMes.TEXTNAME.text += " has won";
      }
      if(this.oPartner.nUserId == winID)
      {
         GameOverMes.TEXTNAME.text = "Game over,\n";
         GameOverMes.TEXTNAME.text += oPartner.getName();
         GameOverMes.TEXTNAME.text += " has won";
      }
   }
   else
   {
      GameOverMes = attachMovie("mcUserLeaveMessage", "mcUserLeaveMessage", 1000000);
      GameOverMes._x = 360;
      GameOverMes._y = 250;
   }
}
var Paketcount = 0;
