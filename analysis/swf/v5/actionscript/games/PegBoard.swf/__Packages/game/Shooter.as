class game.Shooter extends MovieClip
{
   var _btnClick;
   var _cDM;
   var _cNBTube;
   var _canon;
   var _mcBallPlace;
   var _mcCenter;
   var _triangle;
   var bDisabled;
   var currentBall;
   var mcCurrentBall;
   var nStartXPos;
   var bCharged = false;
   var bAiming = false;
   var nIntervalID = 0;
   function Shooter()
   {
      super();
      this._cNBTube = this._parent._smcNextBall;
      this._cDM = game.DataManager.getInstance();
      this._canon.canon1.play();
      this.swapDepths(900000);
      Mouse.addListener(this);
      Key.addListener(this);
      this._btnClick.useHandCursor = false;
      this._btnClick.onRollOver = mx.utils.Delegate.create(this,this.aimOn);
      this._btnClick.onRollOut = mx.utils.Delegate.create(this,this.aimOff);
      this._cDM.nBallXPos = 253;
      this._cDM.nBallYPos = 76;
      this.nStartXPos = this._x;
      this._triangle.gotoAndStop(1);
   }
   function onLevelStart()
   {
      this.currentBall.removeMovieClip();
      this.enable();
      this.notCharged();
      this._canon._rotation = 0;
      this._x = this.nStartXPos;
   }
   function enable()
   {
      this.bDisabled = false;
      this._btnClick.onRelease = mx.utils.Delegate.create(this,this.thisMouseUp);
   }
   function disable()
   {
      this.bDisabled = true;
      delete this._btnClick.onRelease;
   }
   function charged()
   {
      this._parent._mcCursor.gotoAndStop("charged");
      this.bCharged = true;
      this.mcCurrentBall.gotoAndPlay();
   }
   function notCharged()
   {
      this._parent._mcCursor.gotoAndStop("empty");
      this.mcCurrentBall._visible = false;
      this.bCharged = false;
   }
   function watchMouse()
   {
      if(this.bDisabled)
      {
         return undefined;
      }
      var _loc8_;
      var _loc7_;
      var _loc5_;
      var _loc6_;
      var _loc4_ = {x:0,y:0};
      this._mcCenter.localToGlobal(_loc4_);
      _loc8_ = this._parent._xmouse - _loc4_.x;
      _loc7_ = this._parent._ymouse - _loc4_.y;
      _loc5_ = Math.atan(_loc8_ / _loc7_);
      _loc6_ = _loc5_ * 180 / 3.14159;
      var _loc3_;
      if(this._parent._ymouse + 25 > this._canon._y)
      {
         this._canon._rotation = - _loc6_;
         _loc3_ = Math.floor(this._canon._rotation / 3);
         if(_loc3_ > 23)
         {
            _loc3_ = 23;
         }
         if(_loc3_ < 0)
         {
            _loc3_ = 24 + Math.abs(_loc3_);
         }
         if(_loc3_ > 46)
         {
            _loc3_ = 46;
         }
         this._triangle.gotoAndStop(_loc3_);
      }
      if(this.bAiming)
      {
         this._parent._mcCursor._x = _root._xmouse;
         this._parent._mcCursor._y = _root._ymouse;
      }
      this.changeBallCoordinates();
   }
   function thisMouseUp()
   {
      if(!this.bCharged)
      {
         return undefined;
      }
      this._canon.canon1.play();
      this.currentBall.shoot();
      game.MainRadica.getInstance()._cSoundManager._sndCanonFire02Start();
      this.notCharged();
      this._cNBTube.bCharged = false;
      this._cNBTube.moveBallToShooter();
      this._cDM.nBallsLeft--;
      this.currentBall = new MovieClip();
   }
   function onMouseWheel(delta)
   {
      if(this.bDisabled)
      {
         return undefined;
      }
      var _loc2_ = this._x + delta * 5;
      if(_loc2_ < -10 || _loc2_ > 550)
      {
         return undefined;
      }
      this._x += delta * 4;
      this.watchMouse();
   }
   function aimOn()
   {
      if(this.bAiming)
      {
         return undefined;
      }
      this._parent.attachMovie("_mcCursor","_mcCursor",500000);
      this.bAiming = true;
      if(this.bCharged)
      {
         this._parent._mcCursor.gotoAndStop("charged");
      }
      Mouse.hide();
      this.nIntervalID = _global.setInterval(this,"watchMouse",30);
   }
   function aimOff()
   {
      if(!this.bAiming)
      {
         return undefined;
      }
      _global.clearInterval(this.nIntervalID);
      this._parent._mcCursor.removeMovieClip();
      this.bAiming = false;
      Mouse.show();
   }
   function setCurBall(ball)
   {
      this.currentBall = ball;
      this.mcCurrentBall._visible = true;
      this.mcCurrentBall.gotoAndPlay(ball.sType);
   }
   function changeBallCoordinates()
   {
      var _loc2_ = {x:0,y:30};
      this._mcBallPlace.localToGlobal(_loc2_);
      this._cDM.nBallXPos = _loc2_.x;
      this._cDM.nBallYPos = _loc2_.y;
      this.currentBall._x = _loc2_.x;
      this.currentBall._y = _loc2_.y;
   }
   function onKeyDown()
   {
      switch(Key.getCode())
      {
         case 32:
            this.thisMouseUp();
            break;
         case 37:
            this.onMouseWheel(-3);
            break;
         case 39:
            this.onMouseWheel(3);
            break;
         case 38:
         case 40:
         default:
            return;
      }
   }
}
