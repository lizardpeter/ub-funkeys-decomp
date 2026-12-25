class arkadium.ArkMc extends MovieClip
{
   var _aEventList;
   var _bPlaying;
   var _fEndFunction;
   var _nTotalframes;
   var onEnterFrame;
   function ArkMc()
   {
      super();
      this.onInitialize();
   }
   function onInitialize()
   {
      this.stop();
      this._bPlaying = false;
      this._aEventList = new Array();
      this._nTotalframes = this._totalframes;
      this._fEndFunction = this.endFunction;
   }
   function playAnimation(pFrame)
   {
      if(pFrame != undefined)
      {
         this.gotoAndPlay(pFrame);
      }
      else
      {
         this.play();
      }
      this._bPlaying = true;
      this.onEnterFrame = this.trackProgress;
   }
   function endFunction()
   {
      trace("endfunction");
      this.stopAnimation();
   }
   function stopAnimation(pFrame)
   {
      if(pFrame != undefined)
      {
         this.gotoAndStop(pFrame);
      }
      else
      {
         this.stop();
      }
      this._bPlaying = false;
      delete this.onEnterFrame;
   }
   function setEndFunction(fEndFunction)
   {
      this._fEndFunction = fEndFunction;
   }
   function trackProgress()
   {
      if(this._currentframe >= this._nTotalframes)
      {
         this._fEndFunction();
      }
      else if(this._aEventList[this._currentframe] != undefined)
      {
         this._aEventList[this._currentframe]();
      }
   }
   function setTriggerEventByNum(nFrame, fEvent)
   {
      this._aEventList[nFrame] = fEvent;
   }
   function clearTriggerEventByNum(nFrame)
   {
      this._aEventList[nFrame] = undefined;
   }
   function setTriggerEventByName(sFrame, fEvent)
   {
      var _loc2_ = this._currentframe;
      this.gotoAndStop(sFrame);
      this._aEventList[this._currentframe] = fEvent;
      if(this._bPlaying)
      {
         this.gotoAndPlay(_loc2_);
      }
      else
      {
         this.gotoAndStop(_loc2_);
      }
   }
   function clearTriggerEventByName(sFrame)
   {
      var _loc2_ = this._currentframe;
      this.gotoAndStop(sFrame);
      this._aEventList[this._currentframe] = undefined;
      if(this._bPlaying)
      {
         this.gotoAndPlay(_loc2_);
      }
      else
      {
         this.gotoAndStop(_loc2_);
      }
   }
}
