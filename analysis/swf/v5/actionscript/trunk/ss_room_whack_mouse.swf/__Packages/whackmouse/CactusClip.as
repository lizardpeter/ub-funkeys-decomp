class whackmouse.CactusClip extends whackmouse.MouseClip
{
   var _currentframe;
   var _parent;
   var _visible;
   var gotoAndStop;
   var onEnterFrame;
   function CactusClip()
   {
      super();
   }
   function performHit()
   {
      if(this._currentframe == 1)
      {
         whackmouse.SoundController.getInstance().playCactusHit();
         this._parent.trapHit();
         this.gotoAndStop(2);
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
