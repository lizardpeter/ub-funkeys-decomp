class ScissorsClasses.QixWalker extends MovieClip
{
   var CurrentAddr;
   var Edge;
   var EdgePr;
   var PathBD;
   var Position;
   var Vx;
   var Vy;
   var aFr;
   var aPath;
   var bActive;
   var bChangeDirection;
   var bDraw;
   var bReadyCount;
   var cuttingSoundBln;
   var newVx;
   var newVy;
   var nextP;
   var onEnterFrame;
   var prevP;
   var rApp;
   var sc;
   var snippingSoundBln;
   var speed;
   function QixWalker()
   {
      super();
      this.aFr = ["right","up","left","down"];
      this.Vx = this.Vy = 0;
      this.Position = "right";
      this.speed = 1;
      this.CurrentAddr = this.rApp.oLevel.oBoardCreator.getById("0_0");
      this.aPath = new Array();
      this.sc.gotoAndStop("allSc");
      if(!this.rApp.bPause)
      {
         this.setActive(true);
      }
      else
      {
         this.setActive(false);
         this.sc.stop();
      }
      this.PathBD = new flash.display.BitmapData(this.rApp.oLevel.nBoardW * this.rApp.oLevel.nGridSize,this.rApp.oLevel.nBoardH * this.rApp.oLevel.nGridSize,true,0);
      this.rApp.oLevel.oBoardCreator.PathBD.attachBitmap(this.PathBD,100);
      this.rApp.oLevel.oBoardCreator.PathBD._x = this.rApp.X0;
      this.rApp.oLevel.oBoardCreator.PathBD._y = this.rApp.Y0;
      this.cuttingSoundBln = false;
      this.snippingSoundBln = false;
      this.bReadyCount = false;
      this.sc.qixMask.gotoAndStop("notCutFrame");
      setInterval(this,"MotionNormal",30);
   }
   function IfNoSteps(Void)
   {
      var _loc2_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + 1 + "_" + (this.CurrentAddr.j + 0)).flag;
      var _loc7_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + 2 + "_" + (this.CurrentAddr.j + 0)).flag;
      var _loc3_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i - 1 + "_" + (this.CurrentAddr.j + 0)).flag;
      var _loc6_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i - 2 + "_" + (this.CurrentAddr.j + 0)).flag;
      var _loc4_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + "_" + (this.CurrentAddr.j - 1)).flag;
      var _loc8_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + "_" + (this.CurrentAddr.j - 2)).flag;
      var _loc5_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + "_" + (this.CurrentAddr.j + 1)).flag;
      var _loc9_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + "_" + (this.CurrentAddr.j + 2)).flag;
      if((_loc2_ == 0 && _loc7_ == 3 || _loc2_ == 3) && (_loc3_ == 0 && _loc6_ == 3 || _loc3_ == 3) && (_loc4_ == 0 && _loc8_ == 3 || _loc4_ == 3) && (_loc5_ == 0 && _loc9_ == 3 || _loc5_ == 3))
      {
         return true;
      }
      return false;
   }
   function NormalMot()
   {
      var _loc3_ = false;
      this.nextP = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + this.Vx + "_" + (this.CurrentAddr.j + this.Vy));
      var _loc2_ = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + 2 * this.Vx + "_" + (this.CurrentAddr.j + 2 * this.Vy));
      if((this.nextP.flag != 0 || this.isSpaceDown()) && this.nextP != null && this.nextP.flag != 3)
      {
         if(this.nextP.flag == 1 && _loc2_.flag == 0 && !this.CurrentAddr.even && !this.isSpaceDown() || this.nextP.flag == 0 && _loc2_.flag == 3)
         {
            if(this.IfNoSteps())
            {
               this.clearPathFlags();
               this.stopQix();
               this.CurrentAddr = this.rApp.oLevel.oBoardCreator.getById("0_0");
               this._x = this.CurrentAddr.cenX;
               this._y = this.CurrentAddr.cenY;
               this.sc.gotoAndStop("right");
               this.rApp.oLevel.oBoardCreator.mDrawPathLineFill.clear();
            }
         }
         else
         {
            this.moveQix();
            this.stepTo(this.CurrentAddr,this.nextP,this.speed,this.bReadyCount);
            _loc3_ = true;
         }
      }
      if(!_loc3_)
      {
         this.stopAnimation();
      }
   }
   function TurboMot()
   {
      this.NormalMot();
      if(!this.bReadyCount)
      {
         this.NormalMot();
      }
   }
   function MotionNormal(Void)
   {
      if(this.bReadyCount)
      {
         this.rApp.root.cutPaperSound.stop("cutPaperSound");
         this.cuttingSoundBln = false;
         this.rApp.root.scisorsSnipSound.start(10,1);
         this.rApp.oLevel.oBoardCreator.checkEvent(this.aPath);
         this.stopQix();
         this.bReadyCount = false;
         return undefined;
      }
      if(!this.bActive)
      {
         return undefined;
      }
      if(this.isSpaceDown() && this.aPath.length == 0)
      {
         this.sc.stop();
      }
      else
      {
         this.sc.stop();
         this.rApp.root.scisorsSnipSound.stop("scisorsSnipSound");
         this.snippingSoundBln = false;
      }
      var _loc2_ = false;
      if(this.isKeyDown(40))
      {
         this.newVx = 0;
         this.newVy = 1;
         if(this.CurrentAddr.even)
         {
            this.Vx = this.newVx;
            this.Vy = this.newVy;
            this.Position = "down";
         }
         _loc2_ = true;
         if(this.speed == 1)
         {
            this.NormalMot();
         }
         else
         {
            this.TurboMot();
         }
      }
      else if(this.isKeyDown(38))
      {
         this.newVx = 0;
         this.newVy = -1;
         if(this.CurrentAddr.even)
         {
            this.Vx = this.newVx;
            this.Vy = this.newVy;
            this.Position = "up";
         }
         _loc2_ = true;
         if(this.speed == 1)
         {
            this.NormalMot();
         }
         else
         {
            this.TurboMot();
         }
      }
      else if(this.isKeyDown(37))
      {
         this.newVx = -1;
         this.newVy = 0;
         if(this.CurrentAddr.even)
         {
            this.Vx = this.newVx;
            this.Vy = this.newVy;
            this.Position = "left";
         }
         _loc2_ = true;
         if(this.speed == 1)
         {
            this.NormalMot();
         }
         else
         {
            this.TurboMot();
         }
      }
      else if(this.isKeyDown(39))
      {
         this.newVx = 1;
         this.newVy = 0;
         if(this.CurrentAddr.even)
         {
            this.Vx = this.newVx;
            this.Vy = this.newVy;
            this.Position = "right";
         }
         _loc2_ = true;
         if(this.speed == 1)
         {
            this.NormalMot();
         }
         else
         {
            this.TurboMot();
         }
      }
      if(!_loc2_ && !this.CurrentAddr.even)
      {
         this.nextP = this.rApp.oLevel.oBoardCreator.getById(this.CurrentAddr.i + this.Vx + "_" + (this.CurrentAddr.j + this.Vy));
         this.moveQix();
         this.stepTo(this.CurrentAddr,this.nextP,this.speed,this.bReadyCount);
      }
      else if(!_loc2_)
      {
         this.stopAnimation();
      }
   }
   function stepTo(prP, ntP, nFr, fin)
   {
      if(!this.isMove())
      {
         return undefined;
      }
      if(this.aFr[this._currentframe - 1] != this.Position)
      {
         this.gotoAndStop(this.aFr[this._currentframe - 1] + "_" + this.Position);
         this.gotoAndStop(this.Position + "_" + this.aFr[this._currentframe - 1]);
         _global.setTimeout(this,"gotoAndStop",60,this.Position);
      }
      if(this.aPath.length != 0)
      {
         this.sc.play();
         if(!this.cuttingSoundBln)
         {
            this.rApp.root.cutPaperSound.start(0,999);
            this.cuttingSoundBln = true;
         }
      }
      if(this.aPath.length == 0)
      {
         this.sc.play();
         if(!this.snippingSoundBln)
         {
            this.rApp.root.scisorsSnipSound.start(0,999);
            this.snippingSoundBln = true;
         }
      }
      this.prevP = this.CurrentAddr;
      this.CurrentAddr = ntP;
      if(UtilsClasses.Utils.belongArraySimple(this.aPath,this.CurrentAddr))
      {
         this.CurrentAddr.flag = 3;
      }
      this._x = ntP.cenX;
      this._y = ntP.cenY;
      if(this.CurrentAddr.bonus)
      {
         this.rApp.oBonus.DoBonusAction(this.CurrentAddr.sBonus);
      }
      if(fin)
      {
         this.setActive(false);
         if(this.aPath.length == 1)
         {
            this.rApp.oLevel.oBoardCreator.DrawPathLineForFill(this.prevP,this.CurrentAddr);
         }
         UtilsClasses.Utils.DrawBitmapSquare(this.rApp.oLevel.oBoardCreator.mDrawPath,this.CurrentAddr,this.rApp.oLevel.tranMtrx,this.rApp.oLevel.imageBG);
         this.PathBD.draw(this.rApp.oLevel.oBoardCreator.mDrawPath,this.rApp.oLevel._tranMtrx);
         this.rApp.oLevel.oBoardCreator.mDrawPath.clear();
      }
   }
   function stopMotion(Void)
   {
      this.newVx = 0;
      this.newVy = 0;
      this.bChangeDirection = true;
   }
   function stopAnimation(Void)
   {
      this.rApp.root.cutPaperSound.stop("cutPaperSound");
      this.cuttingSoundBln = false;
      this.rApp.root.scisorsSnipSound.stop("scisorsSnipSound");
      this.snippingSoundBln = false;
   }
   function isMove(Void)
   {
      if(this.Vx != 0 || this.Vy != 0)
      {
         return true;
      }
      return false;
   }
   function moveQix()
   {
      this.bReadyCount = false;
      if(this.nextP.flag == 0 && !this.isSpaceDown())
      {
         this.newVx = this.newVy = 0;
         this.stopAnimation();
      }
      if(this.nextP.flag == 0)
      {
         this.aPath.push(this.nextP);
         if(this.aPath.length == 1 && !this.cuttingSoundBln)
         {
            this.rApp.root.cutPaperSound.start(0,999);
            this.cuttingSoundBln = true;
            this.rApp.oLevel.oBoardCreator.glFirstP = this.CurrentAddr;
         }
         if(this.aPath.length > 1)
         {
            UtilsClasses.Utils.DrawBitmapSquare(this.rApp.oLevel.oBoardCreator.mDrawPath,this.CurrentAddr,this.rApp.oLevel.tranMtrx,this.rApp.oLevel.imageBG);
         }
         this.PathBD.draw(this.rApp.oLevel.oBoardCreator.mDrawPath,this.rApp.oLevel._tranMtrx);
         this.rApp.oLevel.oBoardCreator.mDrawPath.clear();
         this.nextP.num = this.aPath.length - 1;
      }
      if(this.nextP.flag == 1 && this.CurrentAddr.flag == 3)
      {
         this.bReadyCount = true;
         UtilsClasses.Utils.DrawBitmapSquare(this.rApp.oLevel.oBoardCreator.mDrawPath,this.CurrentAddr,this.rApp.oLevel.tranMtrx,this.rApp.oLevel.imageBG);
         this.PathBD.draw(this.rApp.oLevel.oBoardCreator.mDrawPath,this.rApp.oLevel._tranMtrx);
         this.rApp.oLevel.oBoardCreator.mDrawPath.clear();
      }
      if(this.nextP.flag == 3 && this.isMove())
      {
         this.clearPathFlags();
         this.stopQix();
         this.CurrentAddr = this.rApp.oLevel.oBoardCreator.getById("0_0");
         this.sc.gotoAndStop("right");
         this._x = this.CurrentAddr.cenX;
         this._y = this.CurrentAddr.cenY;
         this.rApp.oLevel.oBoardCreator.mDrawPathLineFill.clear();
      }
   }
   function stopQix()
   {
      this.Vy = this.Vx = 0;
      this.newVx = 0;
      this.newVy = 0;
      this.bChangeDirection = false;
      this.sc.gotoAndStop("allSc");
      this.rApp.oLevel.oBoardCreator.ClearPath(this.aPath);
      this.aPath = new Array();
      this.EdgePr = this.Edge = false;
      this.bDraw = false;
      if(this.rApp.bPause)
      {
      }
      this.rApp.root.cutPaperSound.stop("cutPaperSound");
      this.cuttingSoundBln = false;
   }
   function clearPathFlags(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.aPath.length)
      {
         this.aPath[_loc2_].flag = 0;
         this.aPath[_loc2_].num = undefined;
         _loc2_ = _loc2_ + 1;
      }
   }
   function killQix()
   {
      this.rApp.root.crossLineSound.stop("crossLineSound");
      this.setActive(false);
      this.clearPathFlags();
      this.stopQix();
      this.rApp.oLevel.oBoardCreator.mDrawPathLineFill.clear();
      this.bDraw = false;
      this.onEnterFrame = null;
      this.rApp.removeLife();
      var cntFlash = 0;
      this.sc.stop();
      this.rApp.root.dieSound.start();
      this.onEnterFrame = function()
      {
         cntFlash++;
         if(cntFlash < 120 && this._alpha > 0)
         {
            this._alpha--;
         }
         if(cntFlash >= 95)
         {
            this._xscale = 100;
            this._yscale = 100;
            this.CurrentAddr = this.rApp.oLevel.oBoardCreator.getById("0_0");
            this.gotoAndStop("right");
            this._x = this.CurrentAddr.cenX;
            this._y = this.CurrentAddr.cenY;
            this.sc.stop();
            this._alpha = 100;
            if(!this.rApp.bPause)
            {
               this.setActive(true);
            }
            delete this.onEnterFrame;
         }
      };
   }
   function setActive(bFlag)
   {
      this.bActive = bFlag;
   }
   function setSpeed(num)
   {
      this.speed = num;
   }
   function isSpaceDown(Void)
   {
      return true;
   }
   function isKeyDown(KEY)
   {
      if(Key.isDown(KEY))
      {
         return true;
      }
      return false;
   }
}
