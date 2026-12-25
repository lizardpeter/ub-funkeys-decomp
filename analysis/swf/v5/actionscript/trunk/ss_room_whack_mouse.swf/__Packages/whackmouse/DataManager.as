class whackmouse.DataManager
{
   var _aLevelDataList;
   var _bSoundOn;
   var _nMiceHit;
   var _nMiceSpotted;
   var _nTotalMiceHit;
   var _nTotalMiceSpotted;
   var _nTotalScore;
   var _nCurrentLevel = 0;
   static var _cInstance = null;
   function DataManager()
   {
      trace("new data manager");
   }
   static function getInstance()
   {
      if(!_cInstance)
      {
         _cInstance = null;
         _cInstance = new whackmouse.DataManager();
      }
      return _cInstance;
   }
   function onInitialize()
   {
      trace("data manager onInitialize()");
      var _loc2_ = new _arkadium_eek.XMLFile();
      _loc2_.loadFile(this,this.levelsLoaded,"levels.xml");
      this.newGame();
   }
   function setSoundOption()
   {
      this._bSoundOn = true;
   }
   function isSoundOn()
   {
      return this._bSoundOn;
   }
   function levelsLoaded(oXMLFile, bSuccess)
   {
      var _loc10_;
      var _loc2_;
      var _loc6_;
      var _loc7_;
      var _loc3_;
      var _loc8_;
      var _loc4_;
      var _loc9_;
      var _loc5_;
      if(bSuccess)
      {
         _loc10_ = new Array();
         _loc10_ = oXMLFile.firstChild.childNodes;
         this._aLevelDataList = new Array(_loc10_.length);
         _loc2_ = 0;
         while(_loc2_ < _loc10_.length)
         {
            this._aLevelDataList[_loc2_] = _loc10_[_loc2_].attributes;
            _loc6_ = Number(this._aLevelDataList[_loc2_].vanilla) + Number(this._aLevelDataList[_loc2_].cheesy) + Number(this._aLevelDataList[_loc2_].glasses) + Number(this._aLevelDataList[_loc2_].hat) + Number(this._aLevelDataList[_loc2_].trap) + Number(this._aLevelDataList[_loc2_].cactus) + Number(this._aLevelDataList[_loc2_].dog) + Number(this._aLevelDataList[_loc2_].cheese);
            _loc7_ = 40;
            _loc3_ = new Array(8);
            _loc3_[0] = Math.floor(_loc7_ / _loc6_ * Number(this._aLevelDataList[_loc2_].vanilla));
            _loc3_[1] = Math.floor(_loc7_ / _loc6_ * Number(this._aLevelDataList[_loc2_].cheesy));
            _loc3_[2] = Math.floor(_loc7_ / _loc6_ * Number(this._aLevelDataList[_loc2_].glasses));
            _loc3_[3] = Math.floor(_loc7_ / _loc6_ * Number(this._aLevelDataList[_loc2_].hat));
            _loc3_[4] = Math.floor(_loc7_ / _loc6_ * Number(this._aLevelDataList[_loc2_].cactus));
            _loc3_[5] = Math.floor(_loc7_ / _loc6_ * Number(this._aLevelDataList[_loc2_].trap));
            _loc3_[6] = Math.floor(_loc7_ / _loc6_ * Number(this._aLevelDataList[_loc2_].dog));
            _loc3_[7] = Math.floor(_loc7_ / _loc6_ * Number(this._aLevelDataList[_loc2_].cheese));
            _loc8_ = new Array();
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc9_ = _loc3_[_loc4_];
               _loc5_ = 0;
               while(_loc5_ < _loc9_)
               {
                  _loc8_.push(_loc4_);
                  _loc5_ = _loc5_ + 1;
               }
               _loc4_ = _loc4_ + 1;
            }
            trace(_loc8_);
            this._aLevelDataList[_loc2_].aWeightedList = _loc8_;
            _loc2_ = _loc2_ + 1;
         }
         whackmouse.EventBroadcaster.getInstance().broadcastMessage("LEVELS_LOADED");
      }
      false;
   }
   function newRound()
   {
      this._nCurrentLevel++;
      trace("new round");
      this._nMiceHit = 0;
      this._nMiceSpotted = 0;
   }
   function newGame()
   {
      this._nCurrentLevel = 0;
      trace("new game");
      this._nTotalMiceHit = 0;
      this._nTotalMiceSpotted = 0;
      this._nTotalScore = 0;
   }
   function moreMice()
   {
      return this._nMiceSpotted != this._aLevelDataList[this._nCurrentLevel - 1].mice;
   }
   function getReleaseTime()
   {
      return Number(this._aLevelDataList[this._nCurrentLevel - 1].appear);
   }
   function getWaitTime()
   {
      return Number(this._aLevelDataList[this._nCurrentLevel - 1].wait);
   }
   function getRiseVelocity()
   {
      return Number(this._aLevelDataList[this._nCurrentLevel - 1].rise_vel);
   }
   function getFallVelocity()
   {
      return Number(this._aLevelDataList[this._nCurrentLevel - 1].fall_vel);
   }
   function getMiceWeight()
   {
      return this._aLevelDataList[this._nCurrentLevel - 1].aWeightedList;
   }
   function getPowerUpPercentage()
   {
      return Number(this._aLevelDataList[this._nCurrentLevel - 1].powerup);
   }
   function cheeseCollected()
   {
      this._nTotalScore += 10;
   }
   function mouseHit()
   {
      this._nMiceHit++;
      this._nTotalMiceHit++;
      this._nTotalScore += 25;
   }
   function getMiceHit(bTotal)
   {
      return !bTotal ? this._nMiceHit : this._nTotalMiceHit;
   }
   function mouseReleased(bGoodMouse)
   {
      if(bGoodMouse)
      {
         this._nMiceSpotted++;
         this._nTotalMiceSpotted++;
      }
   }
   function getMiceReleased(bTotal)
   {
      return !bTotal ? this._nMiceSpotted : this._nTotalMiceSpotted;
   }
   function getMiceMissed(bTotal)
   {
      if(bTotal)
      {
         return this._nTotalMiceSpotted - this._nTotalMiceHit;
      }
      return this._nMiceSpotted - this._nMiceHit;
   }
   function getAccuracy(bTotal)
   {
      var _loc2_;
      if(bTotal)
      {
         _loc2_ = Math.round(this._nTotalMiceHit / this._nTotalMiceSpotted * 100);
      }
      else
      {
         _loc2_ = Math.round(this._nMiceHit / this._nMiceSpotted * 100);
      }
      if(isNaN(_loc2_) || _loc2_ < 0)
      {
         _loc2_ = 0;
      }
      return _loc2_;
   }
   function getScore(bTotal)
   {
      if(bTotal)
      {
         return this._nTotalScore;
      }
      var _loc2_ = this.calculateScore(this._nMiceHit,this._nMiceSpotted);
      this._nTotalScore += _loc2_;
      return _loc2_;
   }
   function calculateScore(nHit, nTotal)
   {
      var _loc1_ = nHit * 100;
      _loc1_ -= (nTotal - nHit) * 50;
      return _loc1_ <= 0 ? 0 : _loc1_;
   }
   function getCurrentLevel()
   {
      return this._nCurrentLevel;
   }
   function getTotalLevels()
   {
      return this._aLevelDataList.length;
   }
   function moreLevels()
   {
      return this._nCurrentLevel != this._aLevelDataList.length;
   }
   function getCurrentLevelData()
   {
      return new Object(this._aLevelDataList[this._nCurrentLevel - 1]);
   }
   function DataManagerRESET()
   {
      trace("delete dataManager");
      delete _cInstance;
   }
}
