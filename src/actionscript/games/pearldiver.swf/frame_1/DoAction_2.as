onEnterFrame = function()
{
   if(_parent == undefined)
   {
      this.gotoAndStop(2);
      return;
   }
   trace("blnGameOn :" + blnGameOn + "blnGameOnCall" + blnGameOnCall);
   if(blnGameOn and blnGameOnCall)
   {
      if(bonusIs != "timeStop")
      {
         runTimer();
      }
      moveTreaters();
      moveRifts();
      moveGhost();
      regBonus();
   }
   clockHolder = clock.text;
};
