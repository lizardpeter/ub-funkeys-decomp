class whackmouse.MouseGroupClip extends MovieClip
{
   var _aMouseList;
   var _bCheeseTaken;
   var _bTrap;
   var _mcCurrentMouseClip;
   var _nCheeseINT;
   var _nFallVelocity;
   var _nIndex;
   var _nRiseVelocity;
   var _nWaitTime;
   var _smcCheese;
   function MouseGroupClip()
   {
      super();
      this.stop();
   }
   function onInitialize(nIndex)
   {
      this._nIndex = nIndex;
      this._aMouseList = new Array(7);
      var _loc2_ = 0;
      while(_loc2_ < this._aMouseList.length)
      {
         this["_smcMouse" + _loc2_].onInitialize();
         this._aMouseList[_loc2_] = this["_smcMouse" + _loc2_];
         _loc2_ = _loc2_ + 1;
      }
   }
   function newRound()
   {
      this._nWaitTime = whackmouse.DataManager.getInstance().getWaitTime();
      this._nRiseVelocity = whackmouse.DataManager.getInstance().getRiseVelocity();
      this._nFallVelocity = whackmouse.DataManager.getInstance().getFallVelocity();
      this._smcCheese._visible = false;
      this._smcCheese.stop();
   }
   function waitingInIdle()
   {
      return this._mcCurrentMouseClip.waitingInIdle();
   }
   function cheeseShowing()
   {
      return this._smcCheese._visible;
   }
   function cheeseTaken()
   {
      return this._bCheeseTaken;
   }
   function waitForCheeseGrab()
   {
      clearInterval(this._nCheeseINT);
   }
   function waitingForPaw()
   {
      return this._mcCurrentMouseClip.waitingForPaw();
   }
   function waitForPawHit()
   {
      this._mcCurrentMouseClip.waitForPawHit();
   }
   function performHit()
   {
      if(this._smcCheese._visible)
      {
         this.takeCheese(true);
      }
      else
      {
         this._mcCurrentMouseClip.performHit();
      }
   }
   function releaseMouse()
   {
      var _loc2_ = whackmouse.DataManager.getInstance().getMiceWeight();
      var _loc3_ = _arkadium_eek.Utility.getRandom(0,_loc2_.length - 1);
      this._mcCurrentMouseClip = this._aMouseList[_loc2_[_loc3_]];
      var _loc4_ = _loc2_[_loc3_] < 4;
      whackmouse.DataManager.getInstance().mouseReleased(_loc4_);
      this._mcCurrentMouseClip.startRise(this._nRiseVelocity,this._nWaitTime,this._nFallVelocity);
   }
   function mouseMovementDone(bMissed)
   {
      var _loc2_ = Math.random();
      if(!bMissed && _loc2_ <= whackmouse.DataManager.getInstance().getPowerUpPercentage())
      {
         trace([_loc2_,whackmouse.DataManager.getInstance().getPowerUpPercentage()]);
         this.showCheese();
      }
      else
      {
         this._parent.mouseReturnedToHole(this._nIndex,bMissed,this._bTrap);
      }
   }
   function showCheese()
   {
      this._bCheeseTaken = false;
      this._smcCheese._visible = true;
      this._smcCheese.play();
      this._nCheeseINT = setInterval(this,"takeCheese",2000);
   }
   function takeCheese(bByCat)
   {
      trace("GONE: " + this._nIndex);
      clearInterval(this._nCheeseINT);
      this._bCheeseTaken = true;
      this._smcCheese._visible = false;
      this._smcCheese.stop();
      if(bByCat)
      {
         whackmouse.DataManager.getInstance().cheeseCollected();
         this._parent.gainLife();
      }
      this._parent.mouseReturnedToHole(this._nIndex,false);
   }
   function trapHit()
   {
      this._parent.trapHit(this._nIndex);
   }
   function dogHit()
   {
      this._parent.dogHit(this._nIndex);
   }
   function dogLeft()
   {
      this._parent.dogLeft(this._nIndex);
   }
}
