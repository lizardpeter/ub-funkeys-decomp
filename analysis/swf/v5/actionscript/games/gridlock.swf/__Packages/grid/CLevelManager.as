class grid.CLevelManager
{
   var MYsectorLevel;
   var completedLevelId;
   var currentLevel;
   var currentSector;
   var levelContainer;
   var objectLevel;
   var objects;
   var sectorLevel;
   var trysNewLevelId;
   var xmlLevelNum;
   static var _instance;
   function CLevelManager()
   {
      this.initialize();
   }
   static function getInstance()
   {
      if(_instance == null)
      {
         _instance = new grid.CLevelManager();
      }
      return _instance;
   }
   function initialize()
   {
      this.levelContainer = grid.CControlsManager.getLevelContainer();
      this.sectorLevel = new Array();
      this.objectLevel = new Array();
      this.objects = new Array();
      this.currentLevel = 0;
      if(!grid.Main.getInstance().toD)
      {
         this.MYsectorLevel = new Array();
         this.completedLevelId = new Array();
      }
   }
   function createSector()
   {
      var _loc3_ = this.levelContainer.getNextHighestDepth();
      var _loc2_ = grid.CGlobalStorage.sectorLinkageName;
      this.currentSector = this.levelContainer.attachMovie(_loc2_,_loc2_ + _loc3_,_loc3_);
   }
   function createLevel()
   {
      trace("fffffffffff");
      this.currentLevel = 0;
      this.completedLevelId = new Array();
      var _loc10_ = grid.CXML.getLevelById(this.currentLevel);
      var _loc5_ = 31;
      var _loc3_;
      var _loc2_;
      var _loc6_;
      var _loc7_;
      var _loc4_;
      if(grid.Main.getInstance().toD)
      {
         _loc3_ = 0;
         while(_loc3_ < grid.CGlobalStorage.totalLevelHeight)
         {
            this.objectLevel[_loc3_] = new Array();
            this.sectorLevel[_loc3_] = new Array();
            grid.CGlobalStorage.depths[_loc3_] = new Array();
            _loc2_ = 0;
            while(_loc2_ < grid.CGlobalStorage.totalLevelWidth)
            {
               this.createSector();
               this.currentSector._x = 0 + _loc2_ * grid.CGlobalStorage.totalObjectWidth;
               this.currentSector._y = 0 + _loc3_ * grid.CGlobalStorage.totalObjectHeight;
               this.currentSector._alpha = 0;
               this.sectorLevel[_loc3_][_loc2_] = this.currentSector;
               this.objectLevel[_loc3_][_loc2_] = 0;
               _loc6_ = _loc5_ - _loc2_ * 6;
               grid.CGlobalStorage.depths[_loc3_][_loc2_] = 10000 + _loc6_;
               _loc2_ = _loc2_ + 1;
            }
            _loc5_ = _loc5_ + 1;
            _loc3_ = _loc3_ + 1;
         }
      }
      else
      {
         _loc3_ = 0;
         while(_loc3_ < grid.CGlobalStorage.totalLevelHeight)
         {
            this.objectLevel[_loc3_] = new Array();
            this.sectorLevel[_loc3_] = new Array();
            grid.CGlobalStorage.depths[_loc3_] = new Array();
            _loc2_ = 0;
            while(_loc2_ < grid.CGlobalStorage.totalLevelWidth)
            {
               this.createSector();
               _loc7_ = new grid.Geom();
               _loc4_ = {x:0,y:0};
               _loc4_ = _loc7_.newXY((_loc3_ - 1) * 40 + _loc2_ * grid.CGlobalStorage.totalObjectWidth,220 + _loc3_ * grid.CGlobalStorage.totalObjectHeight,-0.4363323129985824,0,0);
               this.currentSector._x = Math.floor(_loc4_.x) + 10;
               this.currentSector._y = Math.floor(_loc4_.y) + 40;
               this.currentSector._alpha = 0;
               this.currentSector.currSectX = _loc3_;
               this.currentSector.currSectY = _loc2_;
               this.sectorLevel[_loc3_][_loc2_] = this.currentSector;
               this.objectLevel[_loc3_][_loc2_] = 0;
               _loc6_ = _loc5_ - _loc2_ * 6;
               grid.CGlobalStorage.depths[_loc3_][_loc2_] = 10000 + _loc6_;
               _loc2_ = _loc2_ + 1;
            }
            _loc5_ = _loc5_ + 1;
            _loc3_ = _loc3_ + 1;
         }
         this.formGlogalSectorInfo();
      }
      this.createNextLevel();
   }
   function createLevelAfterRestart()
   {
      this.currentLevel = 0;
      this.createNextLevel();
   }
   function isCompletedLevel(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.completedLevelId.length)
      {
         if(this.completedLevelId[_loc2_] == id)
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function nextXmlLevelId()
   {
      this.trysNewLevelId = this.trysNewLevelId + 1;
      var _loc5_;
      var _loc2_ = 1;
      var _loc4_ = 0;
      var _loc3_ = 8;
      if(this.currentLevel >= 4)
      {
         _loc2_ = 2;
         _loc4_ = 8;
         _loc3_(7);
      }
      if(this.currentLevel >= 6)
      {
         _loc2_ = 3;
         _loc4_ = 15;
         _loc3_ = 5;
      }
      trace("nextXmlLevelId");
      grid.Main.getInstance().timerTime = grid.CXML.getTimeLimit(_loc2_ - 1);
      _loc5_ = _loc4_ + random(_loc3_);
      trace("****Main.getInstance().timerTime " + grid.Main.getInstance().timerTime);
      if(this.isCompletedLevel(_loc5_) && this.trysNewLevelId < 5)
      {
         return this.nextXmlLevelId();
      }
      return _loc5_;
   }
   function createNextLevel()
   {
      trace("createNextLevel");
      if(!grid.Main.getInstance().toD)
      {
         grid.Main.getInstance()._cEventManager.broadcastMessage("CREATE_TIME_BECK");
      }
      this.trysNewLevelId = 0;
      this.xmlLevelNum = this.nextXmlLevelId();
      this.completedLevelId.push(this.xmlLevelNum);
      var _loc2_ = grid.CXML.getLevelById(this.xmlLevelNum);
      this.clearObstacles();
      this.createObstacles(_loc2_.level);
      grid.Main.getInstance()._cEventManager.broadcastMessage("RUN_TIMER");
      this.currentLevel = this.currentLevel + 1;
   }
   function returnCurrLevel()
   {
      trace("CXML");
      var _loc2_ = grid.CXML.getLevelById(this.xmlLevelNum);
      this.clearObstacles();
      this.createObstacles(_loc2_.level);
   }
   function clearObstacles()
   {
      var _loc4_;
      var _loc2_;
      var _loc3_;
      if(grid.Main.getInstance().toD)
      {
         _loc4_ = 0;
         while(_loc4_ < grid.CGlobalStorage.totalLevelHeight)
         {
            _loc2_ = 0;
            while(_loc2_ < grid.CGlobalStorage.totalLevelWidth)
            {
               this.objectLevel[_loc4_][_loc2_] = 0;
               _loc2_ = _loc2_ + 1;
            }
            _loc4_ = _loc4_ + 1;
         }
         _loc3_ = 0;
         while(_loc3_ < this.objects.length)
         {
            this.objects[_loc3_].removeMovieClip();
            _loc3_ = _loc3_ + 1;
         }
         this.objects.splice(0);
      }
      else
      {
         _loc4_ = 0;
         while(_loc4_ < grid.CGlobalStorage.totalLevelHeight)
         {
            _loc2_ = 0;
            while(_loc2_ < grid.CGlobalStorage.totalLevelWidth)
            {
               this.objectLevel[_loc4_][_loc2_] = 0;
               _loc2_ = _loc2_ + 1;
            }
            _loc4_ = _loc4_ + 1;
         }
         _loc3_ = 0;
         while(_loc3_ < this.objects.length)
         {
            this.objects[_loc3_].prizep.removeMovieClip();
            this.objects[_loc3_].prizepEnd.removeMovieClip();
            this.objects[_loc3_].removeMovieClip();
            _loc3_ = _loc3_ + 1;
         }
         this.objects.splice(0);
      }
   }
   function addObject(posX, posY, isMain, linkName)
   {
      var _loc4_ = this.getObjectDirectionByName(linkName);
      var _loc9_ = this.getObjectLengthByName(linkName);
      var _loc5_ = this.sectorLevel[posY][posX];
      var _loc11_ = _loc4_ != grid.CMovedObject.CONST_DIRECTION_HORIZONTAL ? 6 : 6 - posY;
      var _loc7_ = 10000 - (posX + 1) * 133 + (posY + 1) * 344;
      var _loc2_ = grid.CMovedObject(this.levelContainer.attachMovie(linkName,"object" + _loc7_,_loc7_));
      _loc2_.addEventListener(grid.CMovedObject.CONST_ON_OBJECT_SELECT,mx.utils.Delegate.create(this,this.onObjectSelect));
      _loc2_.addEventListener(grid.CMovedObject.CONST_ON_OBJECT_DROP,mx.utils.Delegate.create(this,this.onObjectDrop));
      _loc2_.setDirection(_loc4_);
      _loc2_.setMatrixLength(_loc9_);
      _loc2_.setPoint(posX,posY);
      _loc2_.setMain(isMain);
      var _loc10_ = random(_loc2_._totalframes) + 1;
      _loc2_.gotoAndStop(_loc10_);
      this.setObjectLevelValue(_loc9_,posX,posY,_loc4_,1);
      _loc2_._x = _loc5_._x;
      _loc2_._y = _loc5_._y;
      _loc2_.addPrizep(linkName);
      _loc2_.initGeom();
      _loc2_.changeDepth();
      this.objects.push(_loc2_);
   }
   function createObstacles(level)
   {
      var _loc4_;
      var _loc10_;
      var _loc9_;
      var _loc11_;
      var _loc13_;
      var _loc5_;
      var _loc8_;
      var _loc6_;
      var _loc14_;
      var _loc7_;
      var _loc2_;
      var _loc12_;
      if(grid.Main.getInstance().toD)
      {
         _loc4_ = 0;
         while(_loc4_ < level.length)
         {
            _loc10_ = parseInt(XMLNode(level[_loc4_]).attributes.x);
            _loc9_ = parseInt(XMLNode(level[_loc4_]).attributes.y);
            _loc11_ = Boolean(XMLNode(level[_loc4_]).attributes.main);
            _loc13_ = XMLNode(level[_loc4_]).attributes.name;
            _loc5_ = this.getObjectDirectionByName(_loc13_);
            _loc8_ = this.getObjectLengthByName(_loc13_);
            _loc6_ = this.sectorLevel[_loc9_][_loc10_];
            _loc14_ = _loc5_ != grid.CMovedObject.CONST_DIRECTION_HORIZONTAL ? 6 : 6 - _loc9_;
            _loc7_ = 10000 - (_loc10_ + 1) * 133 + (_loc9_ + 1) * 344;
            _loc2_ = grid.CMovedObject(this.levelContainer.attachMovie(_loc13_,"object" + _loc7_,_loc7_));
            _loc2_.addEventListener(grid.CMovedObject.CONST_ON_OBJECT_SELECT,mx.utils.Delegate.create(this,this.onObjectSelect));
            _loc2_.addEventListener(grid.CMovedObject.CONST_ON_OBJECT_DROP,mx.utils.Delegate.create(this,this.onObjectDrop));
            _loc2_.setDirection(_loc5_);
            _loc2_.setMatrixLength(_loc8_);
            _loc2_.setPoint(_loc10_,_loc9_);
            _loc2_.setMain(_loc11_);
            _loc12_ = random(_loc2_._totalframes) + 1;
            _loc2_.gotoAndStop(_loc12_);
            this.setObjectLevelValue(_loc8_,_loc10_,_loc9_,_loc5_,1);
            _loc2_._x = _loc6_._x;
            _loc2_._y = _loc6_._y;
            this.objects.push(_loc2_);
            _loc4_ = _loc4_ + 1;
         }
      }
      else
      {
         _loc4_ = 0;
         while(_loc4_ < level.length)
         {
            _loc10_ = parseInt(XMLNode(level[_loc4_]).attributes.x);
            _loc9_ = parseInt(XMLNode(level[_loc4_]).attributes.y);
            _loc11_ = Boolean(XMLNode(level[_loc4_]).attributes.main);
            _loc13_ = XMLNode(level[_loc4_]).attributes.name;
            this.addObject(_loc10_,_loc9_,_loc11_,_loc13_);
            _loc4_ = _loc4_ + 1;
         }
      }
   }
   function getObjectDirectionByName(objectName)
   {
      if(grid.Main.getInstance().toD)
      {
         switch(objectName)
         {
            case "vBigBlock2d":
               return grid.CMovedObject.CONST_DIRECTION_VERTICAL;
            case "hBigBlock2d":
               return grid.CMovedObject.CONST_DIRECTION_HORIZONTAL;
            case "vBlock2d":
               return grid.CMovedObject.CONST_DIRECTION_VERTICAL;
            case "hBlock2d":
               return grid.CMovedObject.CONST_DIRECTION_HORIZONTAL;
            case "mainBlock2d":
               return grid.CMovedObject.CONST_DIRECTION_HORIZONTAL;
            default:
               return;
         }
      }
      else
      {
         switch(objectName)
         {
            case "vBigBlock":
               return grid.CMovedObject.CONST_DIRECTION_VERTICAL;
            case "hBigBlock":
               return grid.CMovedObject.CONST_DIRECTION_HORIZONTAL;
            case "vBlock":
               return grid.CMovedObject.CONST_DIRECTION_VERTICAL;
            case "hBlock":
               return grid.CMovedObject.CONST_DIRECTION_HORIZONTAL;
            case "mainBlock":
               return grid.CMovedObject.CONST_DIRECTION_VERTICAL;
            default:
               return;
         }
      }
   }
   function getObjectLengthByName(objectName)
   {
      if(grid.Main.getInstance().toD)
      {
         switch(objectName)
         {
            case "vBigBlock2d":
               return [3,0];
            case "hBigBlock2d":
               return [3,0];
            case "vBlock2d":
               return [2,0];
            case "hBlock2d":
               return [2,0];
            case "mainBlock2d":
               return [2,0];
            default:
               return;
         }
      }
      else
      {
         switch(objectName)
         {
            case "vBigBlock":
               return [3,0];
            case "hBigBlock":
               return [3,0];
            case "vBlock":
               return [2,0];
            case "hBlock":
               return [2,0];
            case "mainBlock":
               return [2,0];
            default:
               return;
         }
      }
   }
   function onObjectSelect(evt)
   {
      if(grid.CControlsManager.getOwner().pauseGame)
      {
         return undefined;
      }
      var _loc3_;
      var _loc2_;
      var _loc13_;
      var _loc5_;
      var _loc4_;
      var _loc11_;
      var _loc7_;
      var _loc9_;
      var _loc8_;
      var _loc10_;
      var _loc6_;
      if(grid.Main.getInstance().toD)
      {
         _loc3_ = grid.CMovedObject(evt.target);
         _loc2_ = _loc3_.getPoint();
         _loc13_ = this.sectorLevel[_loc2_.x][_loc2_.y];
         _loc5_ = _loc3_.getDirection();
         _loc4_ = _loc3_.getMatrixLength();
         _loc11_ = this.getFreeSectorByDirectionForToD(_loc2_.x,_loc2_.y,_loc5_,-1);
         _loc7_ = this.getFreeSectorByDirectionForToD(_loc2_.x + _loc4_[0] - 1,_loc2_.y,_loc5_,1);
         _loc9_ = this.getFreeSectorByDirectionForToD(_loc2_.x,_loc2_.y,_loc5_,-1);
         _loc8_ = this.getFreeSectorByDirectionForToD(_loc2_.x,_loc2_.y + _loc4_[0] - 1,_loc5_,1);
         grid.Main.getInstance()._cSoundManager.Move_Stone_LOOPStart();
         _loc3_.setLimiteMove(_loc11_,_loc7_,_loc9_,_loc8_);
         _loc3_.setCurrentLevel(this.objectLevel);
         this.setObjectLevelValue(_loc4_,_loc2_.x,_loc2_.y,_loc5_,0);
      }
      else
      {
         _loc3_ = grid.CMovedObject(evt.target);
         _loc2_ = _loc3_.getPoint();
         _loc13_ = this.sectorLevel[_loc2_.x][_loc2_.y];
         _loc5_ = _loc3_.getDirection();
         _loc4_ = _loc3_.getMatrixLength();
         if(_loc3_.isMain)
         {
            grid.Main.getInstance()._cSoundManager.yellowStart();
         }
         else
         {
            this.playForNumSound(_loc3_._currentframe);
         }
         _loc10_ = this.getFreeSectorByDirection(_loc2_.x,_loc2_.y,_loc5_,-1,_loc4_[0] - 1);
         _loc6_ = this.getFreeSectorByDirection(_loc2_.x + _loc4_[0] - 1,_loc2_.y,_loc5_,1,_loc4_[0] - 1);
         _loc6_.y = Object(this.getFreeSectorByDirection(_loc2_.x,_loc2_.y + _loc4_[0] - 1,_loc5_,1,_loc4_[0] - 1)).y;
         _loc3_.MYsetLimits(_loc10_,_loc6_);
         _loc3_.setCurrentLevel(this.objectLevel);
         this.setObjectLevelValue(_loc4_,_loc2_.x,_loc2_.y,_loc5_,0);
      }
   }
   function playForNumSound(st)
   {
      if(st == 1)
      {
         grid.Main.getInstance()._cSoundManager.greenStart();
      }
      else if(st == 2)
      {
         grid.Main.getInstance()._cSoundManager.yellowStart();
      }
      else
      {
         grid.Main.getInstance()._cSoundManager.purpleStart();
      }
   }
   function getFreeSectorByDirectionForToD(numX, numY, direction, checkDirection)
   {
      var _loc2_ = 1;
      var _loc11_;
      var _loc5_;
      var _loc7_;
      var _loc6_;
      var _loc13_;
      var _loc8_;
      var _loc9_;
      var _loc4_;
      while(_loc2_ < this.sectorLevel.length)
      {
         _loc11_ = _loc2_ * checkDirection;
         _loc5_ = (_loc2_ - 1) * checkDirection;
         _loc7_ = direction != grid.CMovedObject.CONST_DIRECTION_VERTICAL ? 0 : _loc11_;
         _loc6_ = direction != grid.CMovedObject.CONST_DIRECTION_HORIZONTAL ? 0 : _loc11_;
         _loc13_ = direction != grid.CMovedObject.CONST_DIRECTION_VERTICAL ? 0 : _loc5_;
         _loc8_ = direction != grid.CMovedObject.CONST_DIRECTION_HORIZONTAL ? 0 : _loc5_;
         _loc9_ = this.sectorLevel[numY + _loc13_][numX + _loc8_];
         _loc4_ = direction != grid.CMovedObject.CONST_DIRECTION_HORIZONTAL ? _loc9_._y : _loc9_._x;
         if(this.objectLevel[numY + _loc7_][numX + _loc6_] == 1 || this.objectLevel[numY + _loc7_][numX + _loc6_] == undefined)
         {
            if(direction == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
            {
               if(numY == 2 && numX + _loc8_ == 5)
               {
                  _loc4_ += grid.CGlobalStorage.totalObjectWidth;
               }
            }
            return _loc4_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return 1;
   }
   function getFreeSectorByDirection(numX, numY, direction, checkDirection, blockLen)
   {
      var _loc13_;
      var _loc5_;
      var _loc16_;
      if(direction == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
      {
         if(checkDirection == -1)
         {
            _loc13_ = 0;
            _loc5_ = numX - 1;
            while(_loc5_ >= 0)
            {
               _loc13_ = _loc5_;
               if(this.objectLevel[numY][_loc5_] == 1)
               {
                  _loc13_ = _loc13_ + 1;
                  break;
               }
               _loc5_ = _loc5_ - 1;
            }
            _loc16_ = new Object();
            _loc16_.x = this.sectorLevel[numY][_loc13_]._x;
            _loc16_.y = this.sectorLevel[numY][_loc13_]._y;
            return _loc16_;
         }
         _loc13_ = numX;
         _loc5_ = numX + 1;
         while(_loc5_ < this.objectLevel.length)
         {
            _loc13_ = _loc5_;
            if(this.objectLevel[numY][_loc5_] == 1)
            {
               _loc13_ = _loc13_ - 1;
               break;
            }
            if(_loc5_ == this.objectLevel.length - 1)
            {
               _loc13_ = this.objectLevel.length - 1;
               break;
            }
            _loc5_ = _loc5_ + 1;
         }
         _loc16_ = new Object();
         _loc16_.x = this.sectorLevel[numY][_loc13_ - blockLen]._x;
         _loc16_.y = this.sectorLevel[numY][_loc13_ - blockLen]._y;
         return _loc16_;
      }
      if(direction == grid.CMovedObject.CONST_DIRECTION_VERTICAL)
      {
         if(checkDirection == -1)
         {
            _loc13_ = numY;
            _loc5_ = numY - 1;
            while(_loc5_ >= 0)
            {
               _loc13_ = _loc5_;
               if(this.objectLevel[_loc5_][numX] == 1)
               {
                  _loc13_ = _loc13_ + 1;
                  break;
               }
               _loc5_ = _loc5_ - 1;
            }
            _loc16_ = new Object();
            _loc16_.x = this.sectorLevel[_loc13_][numX]._x;
            _loc16_.y = this.sectorLevel[_loc13_][numX]._y;
            return _loc16_;
         }
         _loc13_ = numY;
         _loc5_ = numY + 1;
         while(_loc5_ < this.objectLevel.length)
         {
            _loc13_ = _loc5_;
            if(this.objectLevel[_loc13_][numX] == 1)
            {
               _loc13_ = _loc13_ - 1;
               break;
            }
            _loc5_ = _loc5_ + 1;
         }
         _loc16_ = new Object();
         _loc16_.x = this.sectorLevel[_loc13_ - blockLen][numX]._x;
         _loc16_.y = this.sectorLevel[_loc13_ - blockLen][numX]._y;
         return _loc16_;
      }
      return undefined;
   }
   function formGlogalSectorInfo()
   {
      _global.sectorLevel = new Array();
      var _loc4_ = 0;
      var _loc3_;
      while(_loc4_ < this.sectorLevel.length)
      {
         _global.sectorLevel[_loc4_] = new Array();
         _loc3_ = 0;
         while(_loc3_ < this.sectorLevel[_loc4_].length)
         {
            _global.sectorLevel[_loc4_][_loc3_] = new Object();
            _global.sectorLevel[_loc4_][_loc3_]._x = this.sectorLevel[_loc4_][_loc3_]._x - 45;
            _global.sectorLevel[_loc4_][_loc3_]._y = this.sectorLevel[_loc4_][_loc3_]._y - 20;
            _global.sectorLevel[_loc4_][_loc3_]._width = 55;
            _global.sectorLevel[_loc4_][_loc3_]._height = 45;
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function setObjectLevelValue(objectMatrixLength, posX, posY, direction, value)
   {
      var _loc2_ = 0;
      while(_loc2_ < objectMatrixLength[0])
      {
         if(direction == grid.CMovedObject.CONST_DIRECTION_VERTICAL)
         {
            this.objectLevel[posY + _loc2_][posX] = value;
         }
         if(direction == grid.CMovedObject.CONST_DIRECTION_VERTICAL)
         {
            this.objectLevel[posY + _loc2_][posX + objectMatrixLength[1]] = value;
         }
         if(direction == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
         {
            this.objectLevel[posY][posX + _loc2_] = value;
         }
         if(direction == grid.CMovedObject.CONST_DIRECTION_HORIZONTAL)
         {
            this.objectLevel[posY + objectMatrixLength[1]][posX + _loc2_] = value;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function findSectorByX(x, y, iNum)
   {
      var _loc5_ = 90000;
      var _loc6_ = -1;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.sectorLevel[iNum].length)
      {
         _loc3_ = Number(Math.sqrt(Math.pow(this.sectorLevel[iNum][_loc2_]._x - x,2) + Math.pow(this.sectorLevel[iNum][_loc2_]._y - y,2)));
         if(_loc3_ < _loc5_)
         {
            _loc5_ = _loc3_;
            _loc6_ = _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc6_;
   }
   function findSectorByY(x, y, iNum)
   {
      var _loc5_ = 90000;
      var _loc6_ = -1;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.sectorLevel[iNum].length)
      {
         _loc3_ = Number(Math.sqrt(Math.pow(this.sectorLevel[_loc2_][iNum]._x - x,2) + Math.pow(this.sectorLevel[_loc2_][iNum]._y - y,2)));
         if(_loc3_ < _loc5_)
         {
            _loc5_ = _loc3_;
            _loc6_ = _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc6_;
   }
   function onObjectDrop(evt)
   {
      if(grid.CControlsManager.getOwner().pauseGame)
      {
         return undefined;
      }
      var _loc2_;
      var _loc9_;
      var _loc8_;
      var _loc3_;
      var _loc4_;
      var _loc6_;
      var _loc5_;
      if(grid.Main.getInstance().toD)
      {
         _loc2_ = grid.CMovedObject(evt.target);
         _loc9_ = Math.floor((_loc2_._x + _loc2_._width / 4) / grid.CGlobalStorage.totalObjectWidth);
         _loc8_ = Math.floor((_loc2_._y + _loc2_._height / 8) / grid.CGlobalStorage.totalObjectHeight);
         _loc3_ = {x:_loc9_,y:_loc8_};
         _loc4_ = _loc2_.getDirection();
         _loc6_ = _loc2_.getMatrixLength();
         _loc2_.setPoint(_loc3_.x,_loc3_.y);
         _loc2_._x = this.sectorLevel[_loc3_.y][_loc3_.x]._x;
         _loc2_._y = this.sectorLevel[_loc3_.y][_loc3_.x]._y;
         this.setObjectLevelValue(_loc6_,_loc3_.x,_loc3_.y,_loc4_,1);
         if(_loc2_.isObjectMain())
         {
            this.checkNextLevelForToD(_loc3_.x);
         }
      }
      else
      {
         _loc2_ = grid.CMovedObject(evt.target);
         _loc9_ = Math.floor((_loc2_._x + _loc2_._width / 4) / grid.CGlobalStorage.totalObjectWidth);
         _loc8_ = Math.floor((_loc2_._y + _loc2_._height / 8) / grid.CGlobalStorage.totalObjectHeight);
         _loc3_ = _loc2_.getPoint();
         _loc4_ = _loc2_.getDirection();
         _loc6_ = _loc2_.getMatrixLength();
         if(_loc4_ == "horizontal")
         {
            _loc5_ = this.findSectorByX(_loc2_._x,_loc2_._y,_loc3_.y);
            _loc2_.setPoint(_loc5_,_loc3_.y);
         }
         else
         {
            _loc5_ = this.findSectorByY(_loc2_._x,_loc2_._y,_loc3_.x);
            _loc2_.setPoint(_loc3_.x,_loc5_);
         }
         _loc2_._x = this.sectorLevel[_loc3_.y][_loc3_.x]._x;
         _loc2_._y = this.sectorLevel[_loc3_.y][_loc3_.x]._y;
         this.setObjectLevelValue(_loc6_,_loc3_.x,_loc3_.y,_loc4_,1);
         if(_loc2_.isObjectMain())
         {
            this.checkNextLevel(_loc3_.y,_loc2_._y);
         }
      }
   }
   function checkNextLevelForToD(currY)
   {
      if(this.objectLevel[0].length - 1 == currY)
      {
         grid.Main.getInstance()._cEventManager.broadcastMessage("SHOW_ROUND_PLACAT");
         grid.CControlsManager.getMainManager().levelComplete();
         this.nextLevel();
      }
   }
   function checkNextLevel(currY, yy)
   {
      if(this.objectLevel[0].length - 1 == currY || yy > 400)
      {
         trace("PobeDa!!!!");
         grid.CControlsManager.getMainManager().showTimeBonus();
      }
   }
   function nextLevel()
   {
      trace("nextLevel");
      this.createNextLevel();
   }
}
