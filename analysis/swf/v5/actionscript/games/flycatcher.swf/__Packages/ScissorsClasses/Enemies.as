class ScissorsClasses.Enemies extends MovieClip
{
   var BALLDIAMETR;
   var BALLDIAMETR2;
   var BALLRADIUS;
   var CONST_TO_GRAD;
   var EnemyCount;
   var EnemyCrawlersCount;
   var FORCE_FR;
   var FiltersFly;
   var FiltersSit;
   var ROUND;
   var _b;
   var bEndRound;
   var bKilledQix;
   var cell0;
   var cell1;
   var count;
   var cr;
   var nActiveCount;
   var nCell;
   var rApp;
   function Enemies(__app)
   {
      super();
      this.rApp = __app;
      this.count = 0;
   }
   function init()
   {
      this.FORCE_FR = 1;
      this.BALLRADIUS = 10;
      this.CONST_TO_GRAD = 57.29577951308232;
      this.BALLDIAMETR2 = 4 * this.BALLRADIUS * this.BALLRADIUS;
      this.BALLDIAMETR = 2 * this.BALLRADIUS;
      this.EnemyCount = this.rApp.oLevel.arrNumEnemies[this.rApp.oLevel.getLevel()];
      this.ROUND = 100000;
      var _loc3_ = new flash.filters.DropShadowFilter();
      _loc3_.quality = 3;
      _loc3_.distance = 20;
      _loc3_.angle = 45;
      _loc3_.alpha = 0.5;
      _loc3_.blurX = _loc3_.blurY = 10;
      this.FiltersFly = new Array();
      this.FiltersFly.push(_loc3_);
      var _loc4_ = new flash.filters.DropShadowFilter();
      _loc4_.quality = 3;
      _loc3_.blurX = _loc3_.blurY = 10;
      _loc4_.distance = 1;
      this.FiltersSit = new Array();
      this.FiltersSit.push(_loc4_);
      this._b = new Array();
      var _loc2_ = 0;
      while(_loc2_ < this.EnemyCount)
      {
         this._b[_loc2_] = this.rApp.root.EnemyHolder.attachMovie("enemy","enemy" + _loc2_,1000 + _loc2_);
         this._b[_loc2_].SaveX = _loc2_ <= 0 ? 200 : this._b[_loc2_ - 1].SaveX + 30;
         this._b[_loc2_].SaveY = 200;
         this._b[_loc2_]._x = this._b[_loc2_].SaveX;
         this._b[_loc2_]._y = this._b[_loc2_].SaveY;
         this._b[_loc2_].dx = Math.random();
         this._b[_loc2_].dy = UtilsClasses.Utils.NormVector(this._b[_loc2_].dx);
         this._b[_loc2_].strength = UtilsClasses.Utils.randRange(this.rApp.oLevel.arrNumEnemiesSpeedsMin[this.rApp.oLevel.getLevel()],this.rApp.oLevel.arrNumEnemiesSpeedsMax[this.rApp.oLevel.getLevel()]);
         this._b[_loc2_].xpos = this._b[_loc2_].SaveX;
         this._b[_loc2_].ypos = this._b[_loc2_].SaveY;
         this._b[_loc2_].type = 0;
         this._b[_loc2_].depth = this._b[_loc2_].getDepth();
         this._b[_loc2_].filters = this.FiltersFly;
         _loc2_ = _loc2_ + 1;
      }
      this.nActiveCount = this.EnemyCount;
      this.rApp.root.EnemyMotion.onEnterFrame = UtilsClasses.DelegateX.create(this,this.EnemyMotion);
      this.bEndRound = false;
      if(this.rApp.bPause)
      {
         this.stopAllEnemies();
      }
   }
   function freezeBonus(Void)
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.EnemyCount)
      {
         if(!this._b[_loc2_].isPocketed)
         {
            this._b[_loc2_].strength = 0;
            this._b[_loc2_].fly.gotoAndStop("sitFr");
            this._b[_loc2_].filters = this.FiltersSit;
            _loc3_ = this._b[_loc2_].depth - 100;
            this._b[_loc2_].swapDepths(_loc3_);
            this._b[_loc2_]._alpha = 50;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function SitAllFlies(Void)
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.EnemyCount)
      {
         if(!this._b[_loc2_].isPocketed)
         {
            this._b[_loc2_].strength = 0;
            this._b[_loc2_].fly.gotoAndStop("sitFr");
            this._b[_loc2_].filters = this.FiltersSit;
            _loc3_ = this._b[_loc2_].depth - 100;
            this._b[_loc2_].swapDepths(_loc3_);
            this.toNormalState(this._b[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function addEnemies(Void)
   {
      if(this.bEndRound)
      {
         return undefined;
      }
      if(this.nActiveCount >= this.rApp.oLevel.arrNumEnemies[this.rApp.oLevel.getLevel()])
      {
         return undefined;
      }
      this._b[this.EnemyCount] = this.rApp.root.EnemyHolder.attachMovie("enemy","enemy" + this.EnemyCount,1000 + this.EnemyCount);
      var _loc3_ = this.rApp.oLevel.oBoardCreator.aCloseBoard[random(this.rApp.oLevel.oBoardCreator.aCloseBoard.length)];
      this._b[this.EnemyCount].SaveX = _loc3_.cenX;
      this._b[this.EnemyCount].SaveY = _loc3_.cenY;
      this._b[this.EnemyCount]._x = this._b[this.EnemyCount].SaveX;
      this._b[this.EnemyCount]._y = this._b[this.EnemyCount].SaveY;
      this._b[this.EnemyCount].dx = Math.random();
      this._b[this.EnemyCount].dy = UtilsClasses.Utils.NormVector(this._b[this.EnemyCount].dx);
      this._b[this.EnemyCount].strength = UtilsClasses.Utils.randRange(this.rApp.oLevel.arrNumEnemiesSpeedsMin[this.rApp.oLevel.getLevel()],this.rApp.oLevel.arrNumEnemiesSpeedsMax[this.rApp.oLevel.getLevel()]);
      this._b[this.EnemyCount].xpos = this._b[this.EnemyCount].SaveX;
      this._b[this.EnemyCount].ypos = this._b[this.EnemyCount].SaveY;
      this._b[this.EnemyCount].type = 0;
      this._b[this.EnemyCount].depth = this._b[this.EnemyCount].getDepth();
      var _loc4_;
      if(this.rApp.root.EnemyMotion.onEnterFrame == null)
      {
         this._b[this.EnemyCount]._alpha = 50;
         this._b[this.EnemyCount].strength = 0;
         this._b[this.EnemyCount].fly.gotoAndStop("sitFr");
         this._b[this.EnemyCount].filters = this.FiltersSit;
         _loc4_ = this._b[this.EnemyCount].depth - 100;
         this._b[this.EnemyCount].swapDepths(_loc4_);
      }
      this._b[this.EnemyCount]._xscale = 50;
      this._b[this.EnemyCount]._yscale = 50;
      this._b[this.EnemyCount].isNew = true;
      this._b[this.EnemyCount].strength = 0;
      this._b[this.EnemyCount].fly.gotoAndStop("sitFr");
      this._b[this.EnemyCount].filters = this.FiltersSit;
      _loc4_ = this._b[this.EnemyCount].depth - 100;
      this._b[this.EnemyCount].swapDepths(_loc4_);
      this._b[this.EnemyCount].nNormalState = _global.setTimeout(this,"toNormalState",2000,this._b[this.EnemyCount]);
      this.EnemyCount = this.EnemyCount + 1;
      this.nActiveCount = this.nActiveCount + 1;
   }
   function toNormalState(oFly)
   {
      _global.clearTimeout(oFly.nNormalState);
      oFly._xscale = 100;
      oFly._yscale = 100;
      oFly.isNew = false;
   }
   function initCrawlers(Void)
   {
      var _loc3_;
      var _loc2_ = 0;
      var _loc4_;
      while(_loc2_ < this.EnemyCrawlersCount)
      {
         if(random(2) == 0)
         {
            _loc3_ = -1;
         }
         else
         {
            _loc3_ = 1;
         }
         this.cr[_loc2_] = this.rApp.root.attachMovie("enemyEdge","enemyCr" + _loc2_,20000 + _loc2_,{rApp:this.rApp,speed:this.rApp.oLevel.aEnemies[2].speed});
         this.cr[_loc2_].Vx = _loc3_ * random(2);
         this.cr[_loc2_].Vy = this.cr[_loc2_].Vx == 0 ? _loc3_ : 0;
         _loc4_ = random(this.rApp.oLevel.oBoardCreator.FrameAr.length);
         this.cr[_loc2_].CurrentAddr = this.rApp.oLevel.oBoardCreator.FrameAr[_loc4_];
         this.rApp.oLevel.oBoardCreator.FrameAr.splice(_loc4_,6);
         this.cr[_loc2_].init();
         _loc2_ = _loc2_ + 1;
      }
   }
   function RemoveAllEnemies(Void)
   {
      this.bEndRound = true;
      var _loc2_ = 0;
      while(_loc2_ < this._b.length)
      {
         this._b[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      var _loc3_ = 0;
      while(_loc3_ < this.cr.length)
      {
         this.cr[_loc3_].removeMovieClip();
         _loc3_ = _loc3_ + 1;
      }
   }
   function PocketAllEnemies(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this._b.length)
      {
         this._b[_loc2_].isPocketed = true;
         this._b[_loc2_]._alpha = 100;
         this._b[_loc2_].gotoAndStop("dollFr");
         this._b[_loc2_].filters = this.FiltersSit;
         if(this._b[_loc2_].isNew)
         {
            this.toNormalState(this._b[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
      this.nActiveCount = 0;
   }
   function EnemyMotion(Void)
   {
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < this.EnemyCount)
      {
         if(!this._b[_loc2_].isPocketed)
         {
            if(this._b[_loc2_].isNew)
            {
               if(this._b[_loc2_]._xscale < 100)
               {
                  this._b[_loc2_]._xscale += 0.7;
                  this._b[_loc2_]._yscale += 0.7;
               }
            }
            else if(this._b[_loc2_].isRotated)
            {
               this._b[_loc2_]._rotation += this._b[_loc2_].nRot * 30;
               if(Math.abs(this._b[_loc2_]._rotation - this._b[_loc2_].new_rot) < 30)
               {
                  this._b[_loc2_].isRotated = false;
                  this._b[_loc2_]._rotation = this._b[_loc2_].new_rot;
               }
            }
            else
            {
               _loc3_ = random(60);
               if(_loc3_ == 1)
               {
                  this._b[_loc2_].strength = 0;
                  this._b[_loc2_].fly.gotoAndStop("sitFr");
                  this._b[_loc2_].filters = this.FiltersSit;
                  _loc4_ = this._b[_loc2_].depth - 100;
                  this._b[_loc2_].swapDepths(_loc4_);
               }
               if(_loc3_ == 0)
               {
                  this._b[_loc2_].dx = Math.random();
                  this._b[_loc2_].dy = UtilsClasses.Utils.NormVector(this._b[_loc2_].dx);
                  this._b[_loc2_].strength = UtilsClasses.Utils.randRange(this.rApp.oLevel.arrNumEnemiesSpeedsMin[this.rApp.oLevel.getLevel()],this.rApp.oLevel.arrNumEnemiesSpeedsMax[this.rApp.oLevel.getLevel()]);
                  this._b[_loc2_].fly.gotoAndPlay(1);
                  this._b[_loc2_].filters = this.FiltersFly;
                  this._b[_loc2_].swapDepths(this._b[_loc2_].depth);
               }
               this._b[_loc2_].xpos = this._b[_loc2_].SaveX;
               this._b[_loc2_].ypos = this._b[_loc2_].SaveY;
               if(this._b[_loc2_].strength)
               {
                  this._b[_loc2_].xtemp = this._b[_loc2_].xpos + this._b[_loc2_].dx * this._b[_loc2_].strength;
                  this._b[_loc2_].ytemp = this._b[_loc2_].ypos + this._b[_loc2_].dy * this._b[_loc2_].strength;
                  this._b[_loc2_].strength *= this.FORCE_FR;
                  this.cell_border(this._b[_loc2_],this._b[_loc2_].xtemp,this._b[_loc2_].ytemp,this._b[_loc2_].xpos,this._b[_loc2_].ypos);
                  this._b[_loc2_].SaveX = Math.floor(this._b[_loc2_].xtemp * this.ROUND) / this.ROUND;
                  this._b[_loc2_].SaveY = Math.floor(this._b[_loc2_].ytemp * this.ROUND) / this.ROUND;
                  this._b[_loc2_]._x = this._b[_loc2_].SaveX;
                  this._b[_loc2_]._y = this._b[_loc2_].SaveY;
                  this._b[_loc2_].new_rot = 90 + Math.atan(this._b[_loc2_].dy / this._b[_loc2_].dx) * 57.29577951308232;
                  if(this._b[_loc2_].dx < 0)
                  {
                     this._b[_loc2_].new_rot -= 180;
                  }
                  if(Math.abs(this._b[_loc2_].new_rot - this._b[_loc2_]._rotation) > 30)
                  {
                     this._b[_loc2_].nRot = Math.abs(this._b[_loc2_].new_rot - this._b[_loc2_]._rotation) / (this._b[_loc2_].new_rot - this._b[_loc2_]._rotation);
                     this._b[_loc2_].isRotated = true;
                  }
                  else
                  {
                     this._b[_loc2_]._rotation = this._b[_loc2_].new_rot;
                  }
               }
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      if(this.bKilledQix)
      {
         if(this.cell0.num < this.rApp.root.Qix.aPath.length - 2)
         {
            this.nCell = this.rApp.root.Qix.aPath[this.cell0.num + 1];
            this.rApp.oLevel.oBoardCreator.DrawPathLine(this.cell0,this.nCell,16711680);
            this.cell0 = this.nCell;
            if(this.cell0 == this.rApp.root.Qix.prevP)
            {
               this.rApp.root.Qix.killQix();
               this.bKilledQix = false;
            }
            if(this.cell0.num < this.rApp.root.Qix.aPath.length - 2 && this.bKilledQix)
            {
               this.nCell = this.rApp.root.Qix.aPath[this.cell0.num + 1];
               this.rApp.oLevel.oBoardCreator.DrawPathLine(this.cell0,this.nCell,16711680);
               this.cell0 = this.nCell;
            }
            if(this.cell0 == this.rApp.root.Qix.prevP && this.bKilledQix)
            {
               this.rApp.root.Qix.killQix();
               this.bKilledQix = false;
            }
            if(this.cell0.num < this.rApp.root.Qix.aPath.length - 2 && this.bKilledQix)
            {
               this.nCell = this.rApp.root.Qix.aPath[this.cell0.num + 1];
               this.rApp.oLevel.oBoardCreator.DrawPathLine(this.cell0,this.nCell,16711680);
               this.cell0 = this.nCell;
            }
         }
         if(this.cell1.num > 0 && this.bKilledQix)
         {
            this.nCell = this.rApp.root.Qix.aPath[this.cell1.num - 1];
            this.rApp.oLevel.oBoardCreator.DrawPathLine(this.cell1,this.nCell,16711680);
            this.cell1 = this.nCell;
            if(this.cell1 == this.rApp.root.Qix.prevP && this.bKilledQix)
            {
               this.rApp.root.Qix.killQix();
               this.bKilledQix = false;
            }
            if(this.cell1.num > 0 && this.bKilledQix)
            {
               this.nCell = this.rApp.root.Qix.aPath[this.cell1.num - 1];
               this.rApp.oLevel.oBoardCreator.DrawPathLine(this.cell1,this.nCell,16711680);
               this.cell1 = this.nCell;
            }
            if(this.cell1 == this.rApp.root.Qix.prevP && this.bKilledQix)
            {
               this.rApp.root.Qix.killQix();
               this.bKilledQix = false;
            }
            if(this.cell1.num > 0 && this.bKilledQix)
            {
               this.nCell = this.rApp.root.Qix.aPath[this.cell1.num - 1];
               this.rApp.oLevel.oBoardCreator.DrawPathLine(this.cell1,this.nCell,16711680);
               this.cell1 = this.nCell;
            }
         }
         if((this.cell1 == this.rApp.root.Qix.prevP || this.cell0 == this.rApp.root.Qix.prevP) && this.bKilledQix)
         {
            this.rApp.root.Qix.killQix();
            this.bKilledQix = false;
         }
      }
   }
   function cell_border(obj, xx, yy, xx0, yy0)
   {
      var _loc7_;
      var _loc6_;
      var _loc10_;
      var _loc5_;
      var _loc11_ = Math.floor(obj.strength / this.rApp.oLevel.nGridSize);
      var _loc4_ = [];
      _loc4_[_loc11_] = obj.strength % this.rApp.oLevel.nGridSize;
      _loc7_ = xx0;
      _loc6_ = yy0;
      var _loc3_ = 0;
      var _loc8_;
      var _loc9_;
      while(_loc3_ < _loc4_.length)
      {
         if(_loc4_[_loc3_] == undefined)
         {
            _loc4_[_loc3_] = this.rApp.oLevel.nGridSize;
         }
         _loc10_ = this.rApp.oLevel.oBoardCreator.getByCoord(_loc7_,_loc6_);
         _loc7_ += _loc4_[_loc3_] * obj.dx;
         _loc6_ += _loc4_[_loc3_] * obj.dy;
         _loc5_ = this.rApp.oLevel.oBoardCreator.getByCoord(_loc7_,_loc6_);
         if(_loc5_.flag == 1)
         {
            _loc8_ = this.getVectorMultiplier(_loc10_,_loc5_);
            obj.xtemp = _loc7_ - _loc4_[_loc3_] * obj.dx;
            obj.ytemp = _loc6_ - _loc4_[_loc3_] * obj.dy;
            obj.dx *= _loc8_.dxM;
            obj.dy *= _loc8_.dyM;
            if(obj.type == 1)
            {
               _loc9_ = this.randomRotate(obj.dx,obj.dy);
               obj.dx = _loc9_._dx;
               obj.dy = _loc9_._dy;
            }
            return undefined;
         }
         if(_loc5_.flag == 2 || _loc5_ == undefined)
         {
            return undefined;
         }
         if(_loc5_.flag == 3)
         {
            if(!this.bKilledQix)
            {
               this.bKilledQix = true;
               this.cell0 = this.cell1 = _loc5_;
               this.rApp.root.crossLineSound.start();
            }
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function getVectorMultiplier(oPoint0, oPoint)
   {
      var _loc2_ = {};
      _loc2_.dxM = oPoint.i == oPoint0.i ? 1 : -1 * Math.abs(oPoint.i - oPoint0.i);
      _loc2_.dyM = oPoint.j == oPoint0.j ? 1 : -1 * Math.abs(oPoint.j - oPoint0.j);
      if(_loc2_.dxM != 1 && _loc2_.dyM != 1)
      {
         if(this.rApp.oLevel.oBoardCreator.getByNumbers(oPoint0.i,oPoint.j).flag == 0)
         {
            _loc2_.dyM = 1;
         }
         if(this.rApp.oLevel.oBoardCreator.getByNumbers(oPoint.i,oPoint0.j).flag == 0 && _loc2_.dyM != 1)
         {
            _loc2_.dxM = 1;
         }
      }
      if(_loc2_.dxM == -1 && _loc2_.dyM == -1)
      {
      }
      return _loc2_;
   }
   function stopAllEnemies(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.cr.length)
      {
         this.cr[_loc2_].StopWalk();
         _loc2_ = _loc2_ + 1;
      }
      this.rApp.root.EnemyMotion.onEnterFrame = null;
      this.SitAllFlies();
   }
   function startAllEnemies(Void)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.EnemyCount)
      {
         this._b[_loc2_]._alpha = 100;
         _loc2_ = _loc2_ + 1;
      }
      this.rApp.root.EnemyMotion.onEnterFrame = UtilsClasses.DelegateX.create(this,this.EnemyMotion);
   }
   function randomRotate($dx0, $dy0)
   {
      var _loc3_;
      var _loc2_;
      var _loc1_;
      random(2) != 0 ? (_loc1_ = -1) : (_loc1_ = 1);
      _loc3_ = $dx0 * Math.cos(_loc1_ * 5 * 0.017453292519943295) - $dy0 * Math.sin(_loc1_ * 5 * 0.017453292519943295);
      _loc2_ = $dx0 * Math.sin(_loc1_ * 5 * 0.017453292519943295) + $dy0 * Math.cos(_loc1_ * 5 * 0.017453292519943295);
      var _loc4_ = {_dx:_loc3_,_dy:_loc2_};
      return _loc4_;
   }
   function removeAfterClose(Void)
   {
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < this.EnemyCount)
      {
         if(!this._b[_loc2_].isPocketed)
         {
            if(this.rApp.oLevel.oBoardCreator.getByCoord(this._b[_loc2_].SaveX,this._b[_loc2_].SaveY).flag == 1)
            {
               this._b[_loc2_]._alpha = 100;
               this._b[_loc2_].isPocketed = true;
               this._b[_loc2_].gotoAndStop("dollFr");
               this._b[_loc2_].filters = this.FiltersSit;
               _loc3_ = this._b[_loc2_].attachMovie("AwardForFly","AwardForFly",100);
               _loc3_._rotation = - this._b[_loc2_]._rotation;
               _loc4_ = (this.rApp.oLevel.getLevel() + 1) * 25;
               _loc3_.mcPoints.tfPoints.text = _loc4_;
               this.nActiveCount = this.nActiveCount - 1;
               this.rApp.setScore(_loc4_);
               if(this._b[_loc2_].isNew)
               {
                  this.toNormalState(this._b[_loc2_]);
               }
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
