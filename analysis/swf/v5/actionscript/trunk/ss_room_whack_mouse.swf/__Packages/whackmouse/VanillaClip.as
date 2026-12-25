class whackmouse.VanillaClip extends whackmouse.MouseClip
{
   var _arrHole;
   var _currentframe;
   var _fnEnterFrame;
   var _nColor;
   var _nIndex;
   var _nStartTime;
   var _parent;
   var _smcAnimation;
   var gotoAndStop;
   var onEnterFrame;
   function VanillaClip()
   {
      super();
      this._smcAnimation.stop();
      this.myIndex();
   }
   function startRise(nRiseVelocity, nWaitTime, nFallVelocity)
   {
      super.startRise(nRiseVelocity,nWaitTime,nFallVelocity);
      this._nColor = _arkadium_eek.Utility.getRandom(1,this._smcAnimation._totalframes);
      this._smcAnimation.gotoAndStop(this._nColor);
   }
   function performHit()
   {
      if(this._currentframe == 1)
      {
         whackmouse.SoundController.getInstance().playMouseHit();
         whackmouse.DataManager.getInstance().mouseHit();
         this.gotoAndStop(2);
         this._smcAnimation.gotoAndStop(this._nColor);
         this.onEnterFrame = this.monitorHitAnimation;
      }
   }
   function monitorHitAnimation()
   {
      if(this._smcAnimation._smcAnimation._currentframe == this._smcAnimation._smcAnimation._totalframes)
      {
         this._smcAnimation._smcAnimation.stop();
         this.startDescent();
      }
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
   function myIndex()
   {
      var _loc2_;
      _loc2_ = String(this);
      var _loc3_;
      _loc3_ = new Array();
      _loc3_ = _loc2_.split(".");
      _loc2_ = _loc3_[_loc3_.length - 2];
      this._nIndex = Number(_loc2_.charAt(length(_loc2_) - 1));
      this._arrHole = new Array();
      this._arrHole[0] = this._parent._parent._smcHole0;
      this._arrHole[1] = this._parent._parent._smcHole1;
      this._arrHole[2] = this._parent._parent._smcHole2;
      this._arrHole[3] = this._parent._parent._smcHole3;
      this._arrHole[4] = this._parent._parent._smcHole4;
      this._arrHole[5] = this._parent._parent._smcHole5;
      this._arrHole[6] = this._parent._parent._smcHole6;
      this._arrHole[7] = this._parent._parent._smcHole7;
   }
   function onPress()
   {
      this._arrHole[this._nIndex].holePress();
   }
   function onRelease()
   {
      this._arrHole[this._nIndex].gotoAndStop(1);
   }
   function onRollOut()
   {
      this._arrHole[this._nIndex].gotoAndStop(1);
   }
   function onReleaseOutside()
   {
      this._arrHole[this._nIndex].gotoAndStop(1);
   }
   function onRollOver()
   {
      this._arrHole[this._nIndex].gotoAndStop(2);
   }
}
