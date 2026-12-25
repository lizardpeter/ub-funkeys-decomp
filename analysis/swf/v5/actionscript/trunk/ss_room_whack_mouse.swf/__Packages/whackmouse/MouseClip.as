class whackmouse.MouseClip extends MovieClip
{
   var _bWaitingForPaw;
   var _fnEnterFrame;
   var _nBottom;
   var _nElapsedTime;
   var _nFallVelocity;
   var _nRiseVelocity;
   var _nStartTime;
   var _nState;
   var _nTop;
   var _nWaitTime;
   var _smcAnimation;
   var onEnterFrame;
   function MouseClip()
   {
      super();
      this.stop();
   }
   function onInitialize()
   {
      whackmouse.EventBroadcaster.getInstance().addEventListener("PAUSE_GAME",mx.utils.Delegate.create(this,this.pauseGame));
      whackmouse.EventBroadcaster.getInstance().addEventListener("UNPAUSE_GAME",mx.utils.Delegate.create(this,this.unpauseGame));
      this._visible = false;
      this._nTop = this._y;
      this._nBottom = this._height + this._nTop + 10;
   }
   function pauseGame()
   {
      if(this.onEnterFrame != undefined)
      {
         this._fnEnterFrame = this.onEnterFrame;
         this.onEnterFrame = undefined;
      }
   }
   function unpauseGame()
   {
      this._nStartTime = getTimer();
      this.onEnterFrame = this._fnEnterFrame;
   }
   function startRise(nRiseVelocity, nWaitTime, nFallVelocity)
   {
      this._nRiseVelocity = nRiseVelocity;
      this._nWaitTime = nWaitTime;
      this._nFallVelocity = nFallVelocity;
      this._visible = true;
      this.gotoAndStop(1);
      this._y = this._nBottom;
      this._nState = 0;
      this._bWaitingForPaw = false;
      this.onEnterFrame = this.updateMovement;
   }
   function startDescent()
   {
      this._nState = 1;
      this.onEnterFrame = this.updateMovement;
   }
   function waitingInIdle()
   {
      return this._nState == 2;
   }
   function waitingForPaw()
   {
      return this._bWaitingForPaw;
   }
   function waitForPawHit()
   {
      this.onEnterFrame = undefined;
      this._bWaitingForPaw = true;
   }
   function performHit()
   {
      if(this._currentframe == 1)
      {
         whackmouse.SoundController.getInstance().playMouseHit();
         trace("hit mouse");
         whackmouse.DataManager.getInstance().mouseHit();
         this.gotoAndStop(2);
         this.onEnterFrame = this.monitorHitAnimation;
      }
   }
   function monitorHitAnimation()
   {
      if(this._smcAnimation._currentframe == this._smcAnimation._totalframes)
      {
         this._smcAnimation.stop();
         this.startDescent();
      }
   }
   function updateMovement()
   {
      if(this._nState == 0)
      {
         this._y -= this._nRiseVelocity;
         this._smcAnimation.funky.gotoAndStop(1);
         if(this._y <= this._nTop)
         {
            this._y = this._nTop;
            this._nState = 2;
            this._nStartTime = getTimer();
            this._nElapsedTime = 0;
         }
      }
      else if(this._nState == 1)
      {
         this._y += this._nFallVelocity;
         this._smcAnimation.funky.gotoAndStop(2);
         if(this._y >= this._nBottom)
         {
            this.endMovement();
         }
      }
      else if(this._nState == 2)
      {
         this._nElapsedTime += getTimer() - this._nStartTime;
         if(this._nElapsedTime >= this._nWaitTime)
         {
            this.startDescent();
         }
         this._nStartTime = getTimer();
      }
   }
   function endMovement()
   {
      this.onEnterFrame = undefined;
      this._visible = false;
      this._parent.mouseMovementDone(this._currentframe == 1);
   }
}
