class whackmouse.HoleClip extends MovieClip
{
   var _bActive;
   var _nIndex;
   var _smcHitArea;
   function HoleClip()
   {
      super();
      this.stop();
   }
   function onInitialize(nIndex)
   {
      this._nIndex = nIndex;
      this._bActive = true;
      this._smcHitArea.onPress = mx.utils.Delegate.create(this,this.holePress);
      this._smcHitArea.onRollOver = mx.utils.Delegate.create(this,this.holeRollOver);
      this._smcHitArea.onRollOut = mx.utils.Delegate.create(this,this.holeRollOut);
      this._smcHitArea.onRelease = mx.utils.Delegate.create(this,this.holeRollOut);
      this._smcHitArea.onReleaseOutside = mx.utils.Delegate.create(this,this.holeRollOut);
   }
   function holeRollOver()
   {
      if(this._bActive)
      {
         this.gotoAndStop(2);
      }
   }
   function holeRollOut()
   {
      this.gotoAndStop(1);
   }
   function holePress()
   {
      if(this._bActive)
      {
         this._parent.holePressed(this._nIndex);
      }
   }
   function pawUsing(bUsed)
   {
      this._bActive = !bUsed;
   }
   function dogShowing(bShowing)
   {
      this._bActive = !bShowing;
   }
}
