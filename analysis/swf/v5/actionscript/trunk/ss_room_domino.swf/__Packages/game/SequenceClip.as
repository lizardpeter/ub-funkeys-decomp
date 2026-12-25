class game.SequenceClip extends MovieClip
{
   var onEnterFrame;
   var stg_mcArrow;
   var stg_mcArrow2;
   var stg_mcBridge;
   function SequenceClip()
   {
      super();
      this.stop();
   }
   function rotateSequence()
   {
      this._rotation += 90;
   }
   function resetSequence()
   {
      this.gotoAndStop(1);
      this.stg_mcBridge.resetSequence();
   }
   function playSequence()
   {
      this.play();
      this.onEnterFrame = this.checkProgress;
   }
   function checkProgress()
   {
      if(this._currentframe == this._totalframes - 3)
      {
         this._parent.sequenceComplete();
      }
      else if(this._currentframe == this._totalframes)
      {
         delete this.onEnterFrame;
         this.stop();
         this._parent.stg_mcDot._visible = false;
      }
   }
   function playBridgeSequence()
   {
      this.stg_mcBridge.playSequence();
   }
   function sequenceComplete()
   {
      this._parent.bridgSequenceComplete();
   }
   function showArrows(bShow)
   {
      this.stg_mcArrow._visible = bShow;
      this.stg_mcArrow2._visible = bShow;
      this.stg_mcBridge.showArrows(bShow);
   }
   function wasClipPlayed(bBridge)
   {
      if(bBridge)
      {
         return this.stg_mcBridge.wasClipPlayed(false);
      }
      return this._currentframe == 1 ? false : true;
   }
}
