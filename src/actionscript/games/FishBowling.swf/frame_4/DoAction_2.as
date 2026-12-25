function eRollOver(obj)
{
   blnRollOver = true;
   Mouse.show();
   if(strState == "force")
   {
      mcArrow.removeMovieClip();
   }
}
function eRollOut(obj)
{
   if(blnRollOver)
   {
      blnRollOver = false;
      trace(blnMouse);
      if(!blnMouse)
      {
         trace("blnRollOver");
         Mouse.hide();
      }
      if(strState == "force")
      {
         this.attachMovie("mcArrow", "mcArrow", 10000);
         mcArrow._x = _xmouse;
         mcArrow._y = _ymouse;
      }
   }
}
this.onEnterFrame = function()
{
   if(!blnRules && !blnPause)
   {
      switch(strState)
      {
         case "ballPos":
            ballPos();
            break;
         case "force":
            force();
            break;
         case "roll":
            roll();
            break;
         case "ballFalls":
            roll();
            break;
      }
   }
   if(strState == "wait" && !blnRules)
   {
      waitCnt++;
      if(waitCnt > waitFrames)
      {
         waitCnt = 0;
         mcHandsWithBall.gotoAndStop(1);
         strState = "ballPos";
      }
   }
};
btnCtrl.onRelease = function()
{
   if(strState == "force" && !blnRollOver && !blnRules)
   {
      if(forceStrike < 0.2)
      {
         forceStrike = 0.2;
      }
      azimuth = Math.atan((mcHandsWithBall._x - center) / (gameHeight - boardTopY));
      moveAngle = (visualAngle - azimuth) / angleRatio + azimuth / 1.02;
      if(moveAngle > maxAngle)
      {
         moveAngle = maxAngle;
      }
      if(moveAngle < -maxAngle)
      {
         moveAngle = -maxAngle;
      }
      dY = -maxSpeed * forceStrike * Math.cos(moveAngle);
      dX = -maxSpeed * forceStrike * Math.sin(moveAngle);
      strState = "roll";
      mcArrow.removeMovieClip();
      mcHandsWithBall.gotoAndPlay(2);
   }
   if(strState == "ballPos" && !blnRollOver && !blnRules)
   {
      strState = "force";
      this._parent.attachMovie("mcArrow", "mcArrow", this._parent.getNextHighestDepth());
      mcArrow._x = this._parent._xmouse;
      mcArrow._y = this._parent._ymouse;
      Mouse.hide();
      blnMouse = false;
   }
};
btnCtrl.onRollOver = function()
{
   eRollOut(btnCtrl);
};
mcRules.btnRules.onPress = function()
{
   mcRulesField.swapDepths(mcRulesField._parent.getNextHighestDepth());
   if(blnRules)
   {
      blnRules = false;
      mcRulesField.gotoAndPlay("disapear");
   }
   else
   {
      blnRules = true;
      mcRulesField._x = center + 14;
      mcRulesField._y = 0;
      mcRulesField.gotoAndPlay(2);
   }
};
mcQuitSubmit.btnQuitSubmit.onRollOver = function()
{
   eRollOver(this);
};
mcSoundOff.btnSoundOff.onRollOver = function()
{
   eRollOver(this);
};
mcSoundOff.btnSoundOn.onRollOver = function()
{
   eRollOver(this);
};
mcRules.btnRules.onRollOver = function()
{
   eRollOver(this);
};
mcHelp.btnHelp.onRollOver = function()
{
   eRollOver(this);
};
mcQuitSubmit.btnQuitSubmit.onRollOut = function()
{
   eRollOut(this);
};
mcSoundOff.btnSoundOff.onRollOut = function()
{
   eRollOut(this);
};
mcSoundOff.btnSoundOn.onRollOut = function()
{
   eRollOut(this);
};
mcRules.btnRules.onRollOut = function()
{
   eRollOut(this);
};
mcHelp.btnHelp.onRollOut = function()
{
   eRollOut(this);
};
gameInit();
newGame();
roundInit();
