class whackmouse.TrapClip extends whackmouse.MouseClip
{
   var _currentframe;
   var _parent;
   var _smcAnimation;
   var _visible;
   var gotoAndStop;
   var onEnterFrame;
   function TrapClip()
   {
      super();
      this._smcAnimation.stop();
   }
   function startRise(nRiseVelocity, nWaitTime, nFallVelocity)
   {
      super.startRise(nRiseVelocity,nWaitTime,nFallVelocity);
      this._smcAnimation.gotoAndStop(1);
   }
   function performHit()
   {
      if(this._currentframe == 1)
      {
         whackmouse.SoundController.getInstance().playMouseTrapHit();
         this._parent.trapHit();
         this.gotoAndStop(2);
         this._smcAnimation.play();
         this.onEnterFrame = this.monitorHitAnimation;
      }
   }
   function endMovement()
   {
      this.onEnterFrame = undefined;
      this._visible = false;
      this._parent.mouseMovementDone(false);
   }
}
