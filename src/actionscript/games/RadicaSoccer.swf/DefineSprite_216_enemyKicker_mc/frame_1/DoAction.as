this.onEnterFrame = function()
{
   if(_root.countDown5Sec._visible)
   {
      return;
   }
   if(_root.blnPracticeSave)
   {
      switch(this.moveDirection.toString())
      {
         case "0":
            return;
            var moveDirection = 0;
            break;
         case "1":
            var moveDirection = 1;
            break;
         case "2":
            var moveDirection = -1;
            break;
      }
      this._x += moveDirection * (_root.yourMoveSpeed * 0.12 + _root.bonusGoalie);
      newFrame = this.henStep._currentframe + moveDirection;
      if(newFrame < 1)
      {
         newFrame = 21;
      }
      if(newFrame > 21)
      {
         newFrame = 1;
      }
      this.henStep.gotoAndStop(newFrame);
   }
};
