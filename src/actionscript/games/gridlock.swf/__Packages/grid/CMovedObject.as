class grid.CMovedObject extends grid.CBase
{
   static var CONST_ON_OBJECT_SELECT = "onObjSelect";
   static var CONST_ON_OBJECT_DROP = "onObjectDrop";
   static var CONST_ON_OBJECT_MOVED = "onObjectMoved";
   static var CONST_DIRECTION_HORIZONTAL = "horizontal";
   static var CONST_DIRECTION_VERTICAL = "vertical";
   function CMovedObject()
   {
      super();
      this.isMove = false;
      this.point = new Object();
      this.objectMatrixLenght = new Array();
      this.currentLevel = new Array();
      this.onPress = this.onObjectPress;
      this.onRelease = this.onObjectRelease;
      this.onReleaseOutside = this.onObjectRelease;
      this.onMouseMove = this.onObjectMouseMove;
      if(!grid.Main.getInstance().toD)
      {
         this.limitXY1 = new Object();
         this.limitXY2 = new Object();
      }
   }
   function MYsetLimits(p1, p2) /*: 4 3 2 */
   {
      this.limitXY1 = p1;
      this.limitXY2 = p2;
      this.objectMoveXLimitLeft = p1.x;
      this.objectMoveXLimitRight = p2.x;
      this.objectMoveYLimitUp = p1.y;
      this.objectMoveYLimitDown = p2.y;
      if(this.isMain && this.objectMoveYLimitDown == 276)
      {
         this.objectMoveYLimitDown += 33;
      }
   }
   function initGeom()
   {
      if(this.objDirection != grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
      {
         this.geom = new grid.Geom(-2.705260340591211, this._x, this._y);
      }
      else
      {
         this.geom = new grid.Geom(-0.4363323129985824, this._x, this._y);
      }
   }
   function setCurrentLevel(value)
   {
      this.currentLevel = value;
   }
   function setMain(value)
   {
      this.isMain = value;
   }
   function isObjectMain()
   {
      return this.isMain;
   }
   function setDirection(value)
   {
      this.objDirection = value;
   }
   function getDirection()
   {
      return this.objDirection;
   }
   function setPoint(numX, numY) /*: 4 3 2 */
   {
      this.point.x = numX;
      this.point.y = numY;
   }
   function getPoint()
   {
      return this.point;
   }
   function setMatrixLength(value)
   {
      this.objectMatrixLenght = value;
   }
   function getMatrixLength()
   {
      return this.objectMatrixLenght;
   }
   function setLimiteMove(xLeft, xRight, yUp, yDown) /*: 6 5 3 4 2 */
   {
      this.objectMoveXLimitLeft = xLeft;
      this.objectMoveXLimitRight = xRight;
      this.objectMoveYLimitUp = yUp;
      this.objectMoveYLimitDown = yDown;
   }
   function onObjectPress() /*: 4 */
   {
      this.isMove = true;
      this.mouseStartX = this._parent._xmouse - this._x;
      this.mouseStartY = this._parent._ymouse - this._y;
      this.dispatchEvent({type: grid.CMovedObject.CONST_ON_OBJECT_SELECT, target: this});
   }
   function wheelStop()
   {
      if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
      {
         this.car.wheel1.gotoAndStop(1);
         this.prizep.car.wheel2.gotoAndStop(1);
         this.prizepEnd.car.wheel2.gotoAndStop(1);
      }
      else
      {
         this.car.wheel2.gotoAndStop(1);
         this.prizep.car.wheel1.gotoAndStop(1);
         this.prizepEnd.car.wheel1.gotoAndStop(1);
      }
   }
   function wheelStart()
   {
      if(this.car.wheel1._currentframe != 1)
      {
         return;
      }
      if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
      {
         this.car.wheel1.gotoAndPlay(2);
         this.prizep.car.wheel2.gotoAndPlay(2);
         this.prizepEnd.car.wheel2.gotoAndPlay(2);
      }
      else
      {
         this.car.wheel2.gotoAndPlay(2);
         this.prizep.car.wheel1.gotoAndPlay(2);
         this.prizepEnd.car.wheel1.gotoAndPlay(2);
      }
   }
   function addPrizep(link)
   {
      this._parent.attachMovie(link + "Prizep", this._name + "Prizep", this._parent.getNextHighestDepth());
      this.prizep = this._parent[this._name + "Prizep"];
      this.prizep._x = this._x;
      this.prizep._y = this._y;
      this.prizep.owner = this._name;
      this.prizep.gotoAndStop(this._currentframe);
      this.prizep.onPress = function()
      {
         this._parent[this.owner].onPress();
      };
      this.prizep.onRelease = function()
      {
         this._parent[this.owner].onRelease();
      };
      this.prizep.onReleaseOutside = function()
      {
         this._parent[this.owner].onRelease();
      };
      this.movePrizep();
      if(this.objectMatrixLenght[0] == 3)
      {
         this.addPrizepEnd(link);
      }
   }
   function addPrizepEnd(link)
   {
      this._parent.attachMovie(link + "PrizepEnd", this._name + "PrizepEnd", this._parent.getNextHighestDepth());
      this.prizepEnd = this._parent[this._name + "PrizepEnd"];
      this.prizepEnd._x = this._x;
      this.prizepEnd._y = this._y;
      this.prizepEnd.owner = this._name;
      this.prizepEnd.gotoAndStop(this._currentframe);
      this.prizepEnd.onPress = function()
      {
         this._parent[this.owner].onPress();
      };
      this.prizepEnd.onRelease = function()
      {
         this._parent[this.owner].onRelease();
      };
      this.prizepEnd.onReleaseOutside = function()
      {
         this._parent[this.owner].onRelease();
      };
      this.movePrizep();
   }
   function movePrizepEnd(dx, dy) /*: 10 9 8 */
   {
      this.prizepEnd._x = dx;
      this.prizepEnd._y = dy;
      var _loc3_ = 0;
      var _loc4_ = 0;
      var _loc7_ = {x: 0, y: 0};
      if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
      {
         _loc4_ = -45;
         _loc3_ = 110;
      }
      else
      {
         _loc4_ = 58;
         _loc3_ = 115;
      }
      var _loc6_ = this.prizepEnd._x + _loc3_;
      var _loc5_ = this.prizepEnd._y + _loc4_;
      var _loc2_ = 1000 + (_loc5_ + _loc6_) * 10 + _loc5_ * 100;
      _loc2_ = Math.floor(_loc2_);
      if(this.prizepEnd.getDepth() != _loc2_)
      {
         this.prizepEnd.swapDepths(_loc2_);
      }
   }
   function movePrizep(dx, dy) /*: 9 8 7 */
   {
      if(this.objectMatrixLenght[0] == 3)
      {
         this.movePrizepEnd(dx, dy);
      }
      var _loc3_ = 0;
      var _loc4_ = 0;
      this.prizep._x = dx;
      this.prizep._y = dy;
      if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
      {
         _loc4_ = -30;
         _loc3_ = 60;
      }
      else
      {
         _loc4_ = 30;
         _loc3_ = 60;
      }
      var _loc6_ = this.prizep._x + _loc3_;
      var _loc5_ = this.prizep._y + _loc4_;
      var _loc2_ = 1000 + (_loc5_ + _loc6_) * 10 + _loc5_ * 100;
      _loc2_ = Math.floor(_loc2_);
      if(this.prizep.getDepth() != _loc2_)
      {
         this.prizep.swapDepths(_loc2_);
      }
   }
   function onObjectRelease() /*: 4 */
   {
      this.isMove = false;
      grid.Main.getInstance()._cSoundManager.Move_Stone_LOOPStop();
      this.dispatchEvent({type: grid.CMovedObject.CONST_ON_OBJECT_DROP, target: this});
      if(!grid.Main.getInstance().toD)
      {
         this.wheelStop();
         this.changeDepth();
         this.movePrizep(this._x, this._y);
      }
   }
   function changeDepth()
   {
      if(grid.Main.getInstance().toD)
      {
         _loc4_ = Math.floor((this._x + this._width / 4) / grid.CGlobalStorage.totalObjectWidth);
         _loc3_ = Math.floor((this._y + this._height / 8) / grid.CGlobalStorage.totalObjectHeight);
         _loc5_ = this.objDirection == grid.CMovedObject.CONST_DIRECTION_VERTICAL ? 6 - _loc3_ : 10;
         _loc2_ = 10000 - (_loc4_ + 1) * 133 + (_loc3_ + 1) * 344;
         this.playSlideSound(_loc4_, _loc3_);
         if(_loc2_ != this.getDepth())
         {
            this.swapDepths(_loc2_);
         }
      }
      else
      {
         _loc2_ = 1000 + (this._y + this._x) * 10 + this._y * 100;
         _loc2_ = Math.floor(_loc2_);
         if(_loc2_ != this.getDepth())
         {
            this.swapDepths(_loc2_);
         }
      }
   }
   function onObjectMouseMove()
   {
      if(!this.isMove)
      {
         return;
      }
      if(grid.Main.getInstance().toD)
      {
         if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
         {
            _loc4_ = this._parent._xmouse - this.mouseStartX;
            _loc5_ = this._parent._xmouse - this.mouseStartX + this._width - grid.CGlobalStorage.totalObjectWidth;
            _loc3_ = Math.abs(this._parent._xmouse - this.mouseMoveSpeed);
            if(_loc4_ > this.objectMoveXLimitLeft && _loc5_ < this.objectMoveXLimitRight)
            {
               this._x = this._parent._xmouse - this.mouseStartX;
            }
            if(_loc4_ < this.objectMoveXLimitLeft)
            {
               if(this.prevMovePoint != this.objectMoveXLimitLeft)
               {
                  grid.Main.getInstance()._cSoundManager.Move_Stone_LOOPStop();
                  if(this.objectMoveXLimitLeft == 0)
                  {
                     grid.Main.getInstance()._cSoundManager.Click_StoneStart();
                  }
                  else
                  {
                     grid.Main.getInstance()._cSoundManager.Stone_Cannot_MoveStart();
                  }
               }
               this._x = this.objectMoveXLimitLeft;
            }
            if(_loc5_ > this.objectMoveXLimitRight)
            {
               _loc2_ = this.objectMoveXLimitRight - this._width + grid.CGlobalStorage.totalObjectWidth + 5;
               if(this.prevMovePoint != _loc2_)
               {
                  grid.Main.getInstance()._cSoundManager.Move_Stone_LOOPStop();
                  trace(this.objectMoveXLimitRight);
                  if(this.objectMoveXLimitRight == 457.5)
                  {
                     if(!this.isMain)
                     {
                        grid.Main.getInstance()._cSoundManager.Click_StoneStart();
                     }
                  }
                  else if(this.objectMoveXLimitRight < 457.5)
                  {
                     trace(this.objectMoveXLimitRight);
                     grid.Main.getInstance()._cSoundManager.Stone_Cannot_MoveStart();
                  }
               }
               this._x = _loc2_;
            }
            this.playGrassSlideSound(this._x);
            this.mouseMoveSpeed = this._parent._xmouse;
         }
         if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_VERTICAL)
         {
            _loc7_ = this._parent._ymouse - this.mouseStartY + 1;
            _loc6_ = this._parent._ymouse - this.mouseStartY + this._height - grid.CGlobalStorage.totalObjectHeight;
            _loc3_ = Math.abs(this._parent._ymouse - this.mouseMoveSpeed);
            if(_loc7_ > this.objectMoveYLimitUp && _loc6_ < this.objectMoveYLimitDown)
            {
               this._y = this._parent._ymouse - this.mouseStartY;
            }
            _loc8_ = this.objectMatrixLenght[0] == 3 ? -5 : -6;
            if(_loc7_ < this.objectMoveYLimitUp)
            {
               if(this.prevMovePoint != this.objectMoveYLimitUp)
               {
                  grid.Main.getInstance()._cSoundManager.Move_Stone_LOOPStop();
                  if(this.objectMoveYLimitUp == 0)
                  {
                     grid.Main.getInstance()._cSoundManager.Click_StoneStart();
                  }
                  else
                  {
                     grid.Main.getInstance()._cSoundManager.Stone_Cannot_MoveStart();
                  }
               }
               this._y = this.objectMoveYLimitUp;
            }
            if(_loc6_ > this.objectMoveYLimitDown)
            {
               _loc2_ = this.objectMoveYLimitDown - this._height + grid.CGlobalStorage.totalObjectWidth - _loc8_;
               if(this.prevMovePoint != _loc2_)
               {
                  grid.Main.getInstance()._cSoundManager.Move_Stone_LOOPStop();
                  if(this.objectMoveYLimitDown == 457.5)
                  {
                     grid.Main.getInstance()._cSoundManager.Click_StoneStart();
                  }
                  else
                  {
                     grid.Main.getInstance()._cSoundManager.Stone_Cannot_MoveStart();
                  }
               }
               this._y = _loc2_;
            }
            this.playGrassSlideSound(this._y);
            this.mouseMoveSpeed = this._parent._ymouse;
         }
         this.changeDepth();
      }
      else
      {
         if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
         {
            _loc4_ = this._parent._xmouse - this.mouseStartX;
            _loc5_ = this._parent._xmouse - this.mouseStartX + 60 - grid.CGlobalStorage.totalObjectWidth;
            _loc3_ = Math.abs(this._parent._xmouse - this.mouseMoveSpeed);
            if(_loc4_ > this.objectMoveXLimitLeft && _loc5_ < this.objectMoveXLimitRight)
            {
               this.wheelStart();
               this._x = this._parent._xmouse - this.mouseStartX;
               this._y = this.geom.moveX(this._x);
               this.movePrizep(this._x, this._y);
            }
            if(_loc4_ < this.objectMoveXLimitLeft)
            {
               if(this.prevMovePoint != this.objectMoveXLimitLeft)
               {
                  this.playHitWallSoundBySpeed(_loc3_);
               }
               this._x = this.objectMoveXLimitLeft;
               this._y = this.geom.moveX(this._x);
               this.movePrizep(this._x, this._y);
            }
            if(_loc5_ > this.objectMoveXLimitRight)
            {
               _loc2_ = this.objectMoveXLimitRight;
               if(this.prevMovePoint != _loc2_)
               {
                  this.playHitWallSoundBySpeed(_loc3_);
               }
               this._x = _loc2_;
               this._y = this.geom.moveX(this._x);
               this.movePrizep(this._x, this._y);
            }
            this.playGrassSlideSound(this._x);
            this.mouseMoveSpeed = this._parent._xmouse;
         }
         if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_VERTICAL)
         {
            trace("111");
            _loc7_ = this._parent._ymouse - this.mouseStartY + 1;
            _loc6_ = this._parent._ymouse - this.mouseStartY + 60 - grid.CGlobalStorage.totalObjectHeight;
            _loc3_ = Math.abs(this._parent._ymouse - this.mouseMoveSpeed);
            if(_loc7_ > this.objectMoveYLimitUp && _loc6_ < this.objectMoveYLimitDown)
            {
               this.wheelStart();
               this._y = this._parent._ymouse - this.mouseStartY;
               this._x = this.geom.moveY(this._y);
               this.movePrizep(this._x, this._y);
            }
            if(_loc7_ < this.objectMoveYLimitUp)
            {
               if(this.prevMovePoint != this.objectMoveYLimitUp)
               {
                  this.playHitWallSoundBySpeed(_loc3_);
               }
               this._y = this.objectMoveYLimitUp;
               this._x = this.geom.moveY(this._y);
               this.movePrizep(this._x, this._y);
            }
            if(_loc6_ > this.objectMoveYLimitDown)
            {
               trace("444");
               _loc2_ = this.objectMoveYLimitDown;
               if(this.prevMovePoint != _loc2_ && (!this.isMain || this.isMain && this._y < 276))
               {
                  this.playHitWallSoundBySpeed(_loc3_);
               }
               if(this.isMain && this.isMain && this._y > 310)
               {
                  _loc2_ = this.objectMoveYLimitDown + 10;
                  trace("555");
               }
               this._y = _loc2_;
               this._x = this.geom.moveY(this._y);
               this.movePrizep(this._x, this._y);
            }
            this.mouseMoveSpeed = this._parent._ymouse;
         }
         this.changeDepth();
      }
   }
   function playHitWallSoundBySpeed(speed)
   {
      if(grid.Main.getInstance().toD)
      {
         if(speed < 15)
         {
            grid.CControlsManager.getMainManager().getSoundManager().playSoundName("Stone_Cannot_Move");
         }
         if(speed > 15 && speed < 25)
         {
            grid.CControlsManager.getMainManager().getSoundManager().playSoundName("Stone_Cannot_Move");
         }
         if(speed > 25)
         {
            grid.CControlsManager.getMainManager().getSoundManager().playSoundName("Stone_Cannot_Move");
         }
      }
      else
      {
         if(speed < 15)
         {
            grid.Main.getInstance()._cSoundManager.crash_lightStart();
         }
         if(speed > 15 && speed < 25)
         {
            grid.Main.getInstance()._cSoundManager.crash_hardStart();
         }
         if(speed > 25)
         {
            grid.Main.getInstance()._cSoundManager.crash_medStart();
         }
      }
   }
   function playSlideSound(currX, currY) /*: 6 4 3 */
   {
      return;
      var _loc2_ = false;
      var _loc5_ = this.isChanged(currX, currY);
      if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
      {
         if((this.currentLevel[currY + 1][currX] == 1 || this.currentLevel[currY - 1][currX] == 1) && _loc5_)
         {
            _loc2_ = true;
         }
      }
      if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_VERTICAL)
      {
         if((this.currentLevel[currY][currX + 1] == 1 || this.currentLevel[currY][currX - 1] == 1) && _loc5_)
         {
            _loc2_ = true;
         }
      }
      if(_loc2_)
      {
         if(grid.Main.getInstance().toD)
         {
            grid.CControlsManager.getMainManager().getSoundManager().playSoundNameRandom("Stones_Sliding");
         }
         else
         {
         }
      }
   }
   function isChanged(currX, currY) /*: 5 4 3 */
   {
      var _loc2_ = false;
      if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
      {
         if(currX > this.levelXChanged || currX < this.levelXChanged)
         {
            _loc2_ = true;
         }
      }
      if(this.objDirection == grid.CMovedObject.CONST_DIRECTION_VERTICAL)
      {
         if(currY > this.levelYChanged || currY < this.levelYChanged)
         {
            _loc2_ = true;
         }
      }
      this.levelXChanged = currX;
      this.levelYChanged = currY;
      return _loc2_;
   }
   function playGrassSlideSound(targetPos)
   {
      if(grid.Main.getInstance().toD)
      {
         if(targetPos > this.prevMovePoint && this.moveDirection != "RIGHT")
         {
            grid.CControlsManager.getMainManager().getSoundManager().playSoundNameRandom("Stone_On_Grass_Slide");
            this.moveDirection = "RIGHT";
         }
         else if(targetPos < this.prevMovePoint && this.moveDirection != "LEFT")
         {
            grid.CControlsManager.getMainManager().getSoundManager().playSoundNameRandom("Stone_On_Grass_Slide");
            this.moveDirection = "LEFT";
         }
         this.prevMovePoint = targetPos;
      }
      else
      {
         return;
         if(targetPos > this.prevMovePoint && this.moveDirection != "RIGHT")
         {
            this.moveDirection = "RIGHT";
         }
         else if(targetPos < this.prevMovePoint && this.moveDirection != "LEFT")
         {
            this.moveDirection = "LEFT";
         }
         this.prevMovePoint = targetPos;
      }
   }
   function findPosInSectors()
   {
      for(var _loc4_ = 0; _loc4_ < _global.sectorLevel.length; _loc4_++)
      {
         for(_loc3_ = 0; _loc3_ < _global.sectorLevel[_loc4_].length; _loc3_++)
         {
            if(this._x >= _global.sectorLevel[_loc4_][_loc3_]._x && this._x <= _global.sectorLevel[_loc4_][_loc3_]._x + _global.sectorLevel[_loc4_][_loc3_]._width && this._y >= _global.sectorLevel[_loc4_][_loc3_]._y && this._y <= _global.sectorLevel[_loc4_][_loc3_]._y + _global.sectorLevel[_loc4_][_loc3_]._height)
            {
               _loc5_ = new Object();
               _loc5_.i = _loc4_;
               _loc5_.j = _loc3_;
               return _loc5_;
            }
         }
      }
      return null;
   }
}
