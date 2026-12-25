class PartTangram extends MovieClip
{
   var CONST_DRAG_DEPTH;
   var CONST_TO_GRAD;
   var Filters;
   var MAX_X;
   var MAX_Y;
   var MIN_X;
   var MIN_Y;
   var Partnew;
   var __blurFilter;
   var bitmapFigure;
   var initialR;
   var initialX;
   var initialY;
   var mPart;
   var moveMe;
   var nDepth;
   var nSG;
   var nUp;
   var onEnterFrame;
   var root;
   var rotation;
   var sf;
   var sr;
   var sx;
   var sy;
   var type;
   function PartTangram()
   {
      super();
      this.root = _root;
      this.cacheAsBitmap = true;
   }
   function init(Void)
   {
      this.CONST_TO_GRAD = 57.29577951308232;
      this.CONST_DRAG_DEPTH = 10000;
      this.MAX_X = 705;
      this.MIN_X = -25;
      this.MAX_Y = 405;
      this.MIN_Y = -35;
      this._xscale = this._yscale = 100;
      this.mPart = this.mPart;
      this.nDepth = this.getDepth();
      var _loc2_ = this;
      this.__blurFilter = new flash.filters.BlurFilter(3,3,2);
      this.Filters = [];
      this.Filters.push(this.__blurFilter);
      this.mPart.filters = this.Filters;
      this.nSG = 15;
      this.nUp = 5;
      this.bitmapFigure.btn.onRelease = mx.utils.Delegate.create(this,this.releaseMe);
      this.bitmapFigure.btn.onReleaseOutside = mx.utils.Delegate.create(this,this.releaseMeOutside);
   }
   function drag()
   {
      if(this.root.mcHelpScreen != undefined || this.root.btnSound._currentframe != 1)
      {
         return undefined;
      }
      var _loc3_ = !(this._parent._xmouse <= this.MAX_X && this._parent._xmouse >= this.MIN_X) ? this.MIN_X : this._parent._xmouse;
      if(this._parent._xmouse > this.MAX_X)
      {
         _loc3_ = this.MAX_X;
      }
      var _loc2_ = !(this._parent._ymouse <= this.MAX_Y && this._parent._ymouse >= this.MIN_Y) ? this.MIN_Y : this._parent._ymouse;
      if(this._parent._ymouse > this.MAX_Y)
      {
         _loc2_ = this.MAX_Y;
      }
      var _loc5_ = this.root.MyApp.rWorkArea.SwapToGrid(_loc3_,this.nSG);
      var _loc4_ = this.root.MyApp.rWorkArea.SwapToGrid(_loc2_ + this.nUp,this.nSG);
      if((_loc5_ != this._x || _loc4_ != this._y) && this.root.mcCursor._currentframe != 2)
      {
         this.root.mcCursor.gotoAndStop("down");
      }
      this._x = _loc5_;
      this._y = _loc4_;
   }
   function placePartsOnGrass(Void)
   {
      this.initialR = this.mPart._rotation = this.sr;
      this.Partnew.gotoAndStop(this.sf);
      this.initialX = this._x = this.sx;
      this.initialY = this._y = this.sy;
      this.alignSecondParts();
      this.bitmapFigure.btn.onRelease = mx.utils.Delegate.create(this,this.releaseMe);
      this.bitmapFigure.btn.onReleaseOutside = mx.utils.Delegate.create(this,this.releaseMeOutside);
   }
   function setTypeRotation(localtype, localrot)
   {
      this.type = localtype;
      this.rotation = localrot;
      this.init();
   }
   function getPartType(Void)
   {
      return this.type;
   }
   function getPartRotation(Void)
   {
      return this.rotation;
   }
   function alignSecondParts()
   {
      this.root.MyApp.rWorkArea.ContainerPartCopyForCheckSolution["PartTangram" + this.type]._x = this._x;
      this.root.MyApp.rWorkArea.ContainerPartCopyForCheckSolution["PartTangram" + this.type]._y = this._y;
      this.root.MyApp.rWorkArea.ContainerPartCopyForCheckSolution["PartTangram" + this.type]._rotation = this.mPart._rotation;
   }
   function rotateMe()
   {
      this.root.mcCursor.gotoAndStop("rotate");
      var _loc3_ = this.mPart._rotation + 45;
      _loc3_ = Math.round(_loc3_ / 45) * 45;
      var _loc2_ = _loc3_ / 45;
      if(_loc2_ < 0)
      {
         _loc2_ = 9 + _loc2_;
      }
      else if(_loc2_ > 0)
      {
         _loc2_ = _loc2_ + 1;
      }
      else if(_loc2_ == 0)
      {
         _loc2_ = 1;
      }
      this.Partnew.gotoAndStop(_loc2_);
      this.mPart._rotation = _loc3_;
      this.root.MyApp.rSoundManager.playRandom("Rotating_Stone_Shape");
      this.alignSecondParts();
      this.bitmapFigure.btn.onRelease = mx.utils.Delegate.create(this,this.releaseMe);
      this.bitmapFigure.btn.onReleaseOutside = mx.utils.Delegate.create(this,this.releaseMeOutside);
   }
   function releaseMe()
   {
      if(!this.moveMe)
      {
         this.root.mActivePart.swapDepths(this.root.mActivePart.nDepth);
         this.root.mActivePart.releaseMeOutside();
         this.root.mActivePart = this;
         this.swapDepths(this.CONST_DRAG_DEPTH);
         this.root.MyApp.rSoundManager.playRandom("Lifting_Stone_Shape");
         this.bitmapFigure._y -= this.nUp;
         this.onEnterFrame = mx.utils.Delegate.create(this,this.drag);
         this.root.mcCursor.gotoAndStop("down");
         this.moveMe = true;
         this.root.btnHelp.btn.enabled = false;
         this.root.btnSound.btn.enabled = false;
         this.root.btnSound.gotoAndStop(1);
      }
      else
      {
         this.releaseMeOutside();
      }
   }
   function releaseMeOutside()
   {
      if(this.moveMe)
      {
         this.root.MyApp.rSoundManager.playRandom("Drop_Heavy_Stone");
         this.bitmapFigure._y = 0;
         this.onEnterFrame = null;
         this.root.mcCursor.gotoAndStop("standard");
         this.moveMe = false;
         this._x = this.root.MyApp.rWorkArea.SwapToGrid(this._x,this.nSG);
         this._y = this.root.MyApp.rWorkArea.SwapToGrid(this._y,this.nSG);
         this.root.mActivePart = null;
         this.alignSecondParts();
         if(this.root.MyApp.rWorkArea.checkSolution())
         {
            this.root.MyApp.rTimer.stopTimer();
            this.root.MyApp.nextLevel();
         }
      }
      this.root.btnHelp.btn.enabled = true;
      this.root.btnSound.btn.enabled = true;
   }
}
