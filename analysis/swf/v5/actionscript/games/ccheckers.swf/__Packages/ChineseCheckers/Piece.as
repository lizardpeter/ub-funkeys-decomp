class ChineseCheckers.Piece extends arkadium.ArkMc
{
   var _mcGamePiece;
   var _parent;
   var _sNextFrame;
   var _x;
   var _y;
   var nFramesLeft;
   var nX;
   var nY;
   var onEnterFrame;
   var playAnimation;
   var setEndFunction;
   var setTriggerEventByName;
   var stopAnimation;
   var swapDepths;
   function Piece()
   {
      super();
      this.initializePiece();
   }
   function initializePiece()
   {
      this.setTriggerEventByName("jump_ul",mx.utils.Delegate.create(this,this.triggerNextAnimation));
      this.setTriggerEventByName("jump_ur",mx.utils.Delegate.create(this,this.triggerNextAnimation));
      this.setTriggerEventByName("jump_dl",mx.utils.Delegate.create(this,this.triggerNextAnimation));
      this.setTriggerEventByName("jump_dr",mx.utils.Delegate.create(this,this.triggerNextAnimation));
      this.setTriggerEventByName("jump_l",mx.utils.Delegate.create(this,this.triggerNextAnimation));
      this.setTriggerEventByName("jump_r",mx.utils.Delegate.create(this,this.triggerNextAnimation));
      this.setEndFunction(this.triggerNextAnimation);
      this.setTriggerEventByName("swap_ul",mx.utils.Delegate.create(this,this.swapToNewDepth));
      this.setTriggerEventByName("swap_ur",mx.utils.Delegate.create(this,this.swapToNewDepth));
      this.setTriggerEventByName("swap_dl",mx.utils.Delegate.create(this,this.swapToNewDepth));
      this.setTriggerEventByName("swap_dr",mx.utils.Delegate.create(this,this.swapToNewDepth));
      this.setTriggerEventByName("swap_l",mx.utils.Delegate.create(this,this.swapToNewDepth));
      this.setTriggerEventByName("swap_r",mx.utils.Delegate.create(this,this.swapToNewDepth));
   }
   function triggerNextAnimation()
   {
      switch(this._sNextFrame)
      {
         case "jump_ul":
            this._x -= 46;
            this._y -= 56;
            break;
         case "jump_ur":
            this._x += 46;
            this._y -= 56;
            break;
         case "jump_dl":
            this._x -= 46;
            this._y += 56;
            break;
         case "jump_dr":
            this._x += 46;
            this._y += 56;
            break;
         case "jump_l":
            this._x -= 92;
            break;
         case "jump_r":
            this._x += 92;
            break;
         case undefined:
            this.swapDepths(this.nY * 100 + 50);
      }
      this._sNextFrame = this._parent._parent._aPath.pop();
      if(this._sNextFrame == undefined)
      {
         this.stopAnimation(1);
         this.swapDepths(this.nY * 100 + this.nX);
         this._mcGamePiece.mcGlow._visible = false;
         this._parent._parent.completeJump(this);
      }
      else
      {
         ChineseCheckers.Main.getInstance()._cSoundManager.sushiJumpStart();
         this.playAnimation(this._sNextFrame);
      }
   }
   function slideToLocation()
   {
      ChineseCheckers.Main.getInstance()._cSoundManager.sushiSlideStart();
      this.onEnterFrame = function()
      {
         if(this.nX * 46 + this.nY * 23 - this._x > 0)
         {
            if(1 > Math.abs(this._y - this.nY * 28))
            {
               this._x += 9.2;
            }
            else
            {
               this._x += 4.6;
            }
         }
         else if(1 > Math.abs(this._y - this.nY * 28))
         {
            this._x -= 9.2;
         }
         else
         {
            this._x -= 4.6;
         }
         if(this.nY * 28 - this._y > 0)
         {
            this._y += 5.6;
         }
         else if(this.nY * 28 - this._y < 0)
         {
            this._y -= 5.6;
         }
         this.nFramesLeft--;
         if(this.nFramesLeft == 0)
         {
            this._y = this.nY * 28;
            this._x = this.nX * 46 + this.nY * 23;
            this.swapDepths(this.nY * 100 + this.nX);
            this._mcGamePiece.mcGlow._visible = false;
            this._parent._parent.completeJump(this);
            delete this.onEnterFrame;
         }
      };
   }
   function swapToNewDepth()
   {
      switch(this._sNextFrame)
      {
         case "jump_ul":
            this.nY -= 2;
            break;
         case "jump_ur":
            this.nX += 2;
            this.nY -= 2;
            break;
         case "jump_dl":
            this.nX -= 2;
            this.nY += 2;
            break;
         case "jump_dr":
            this.nY += 2;
            break;
         case "jump_l":
            this.nX -= 2;
            break;
         case "jump_r":
            this.nX += 2;
      }
      this.swapDepths(this.nY * 100 + 50);
   }
}
