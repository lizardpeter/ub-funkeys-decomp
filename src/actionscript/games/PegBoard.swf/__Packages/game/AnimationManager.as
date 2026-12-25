class game.AnimationManager extends MovieClip
{
   function AnimationManager()
   {
      super();
      this.aExtras = new Array();
      this._cDM = game.DataManager.getInstance();
      this.stopAll();
      this.randomizeFlowers();
   }
   function registerExtra(mcExtra)
   {
      trace("mcExtra " + mcExtra.sType);
      this.aExtras.push(mcExtra);
   }
   function startRandomExtra()
   {
      if(this.blPauseNow)
      {
         return;
      }
      var _loc2_ = random(this.aExtras.length);
      if(this.aExtras[_loc2_].bInGame)
      {
         this.startRandomExtra();
         return;
      }
      this._cDM._aExtraOjcts.push(this.aExtras[_loc2_]);
      this.aExtras[_loc2_].go();
      this.currentExtras = this.aExtras[_loc2_];
   }
   function extraFinished(mcExtra)
   {
      this.stopExtra(mcExtra);
      for(var _loc2_ = 0; _loc2_ < this._cDM._aExtraOjcts.length; _loc2_++)
      {
         if(this._cDM._aExtraOjcts[_loc2_] == mcExtra)
         {
            this._cDM._aExtraOjcts.splice(_loc2_, 1);
         }
      }
      this.startRandomExtra();
   }
   function stopExtra(mcExtra)
   {
      mcExtra.gotoAndStop(1);
   }
   function randomizeFlowers()
   {
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      for(var _loc2_ = 0; _loc2_ <= 5; _loc2_++)
      {
         _loc4_ = "_mcFlower" + String(_loc2_);
         _loc3_ = this._parent._mcFlowers[_loc4_];
         _loc5_ = random(_loc3_._totalframes);
         _loc3_.gotoAndStop(_loc5_);
      }
   }
   function fowersGo()
   {
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      for(var _loc2_ = 0; _loc2_ <= 5; _loc2_++)
      {
         _loc3_ = "_mcFlower" + String(_loc2_);
         _loc4_ = this._parent._mcFlowers[_loc3_];
         _loc4_.play();
      }
   }
   function fowersStop()
   {
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      for(var _loc2_ = 0; _loc2_ <= 5; _loc2_++)
      {
         _loc3_ = "_mcFlower" + String(_loc2_);
         _loc4_ = this._parent._mcFlowers[_loc3_];
         _loc4_.stop();
      }
   }
   function onLevelStart()
   {
      trace("onLevelStart");
      this.resetAll();
      this.fowersGo();
      _global.setTimeout(this, "startRandomExtra", 40);
   }
   function setChances()
   {
      var _loc3_ = 0;
      for(var _loc2_ = 0; _loc2_ < this.aExtras.length; _loc2_++)
      {
         switch(this.aExtras[_loc2_].sType)
         {
            case "MOSQUITO":
               this.aExtras[_loc2_].nStartCh = _loc3_;
               _loc3_ += Number(this._cDM._xAnimation.attributes.mosqPerc);
               this.aExtras[_loc2_].nLastCh = _loc3_;
               break;
            case "BEE":
               this.aExtras[_loc2_].nStartCh = _loc3_;
               _loc3_ += Number(this._cDM._xAnimation.attributes.beePerc);
               this.aExtras[_loc2_].nLastCh = _loc3_;
               break;
            case "SOCK":
               this.aExtras[_loc2_].nStartCh = _loc3_;
               _loc3_ += Number(this._cDM._xAnimation.attributes.sockPerc);
               this.aExtras[_loc2_].nLastCh = _loc3_;
               break;
            case "ROLLY":
               this.aExtras[_loc2_].nStartCh = _loc3_;
               _loc3_ += Number(this._cDM._xAnimation.attributes.rollyPerc);
               this.aExtras[_loc2_].nLastCh = _loc3_;
               break;
         }
      }
   }
   function onLevelEnd()
   {
      this.clearArray();
      this.stopAll();
   }
   function clearArray()
   {
      for(var _loc2_ = 0; _loc2_ < this._cDM._aExtraOjcts.length; _loc2_++)
      {
         this._cDM._aExtraOjcts[_loc2_].onStart();
      }
      this._cDM._aExtraOjcts = new Array();
   }
   function pauseAll()
   {
      this.currentExtras.stop();
      if(this.currentExtras._mcSock0)
      {
         this.currentExtras._mcSock0.stop();
      }
      if(this.currentExtras.bee1._currentframe == 3)
      {
         this.blPauseNow = true;
      }
      else if(this.currentExtras._smcRolly._currentframe > 1)
      {
         this.blPauseNow = true;
      }
   }
   function unPauseAll()
   {
      if(this.blPauseNow)
      {
         this.blPauseNow = false;
         this.startRandomExtra();
         return;
      }
      this.currentExtras.play();
      if(this.currentExtras._mcSock0)
      {
         this.currentExtras._mcSock0.play();
      }
   }
   function resetAll()
   {
      for(var _loc2_ = 0; _loc2_ < this.aExtras.length; _loc2_++)
      {
         this.aExtras[_loc2_].reset();
      }
   }
   function stopAll()
   {
      for(var _loc2_ = 0; _loc2_ < this.aExtras.length; _loc2_++)
      {
         this.aExtras[_loc2_].gotoAndStop(1);
      }
      this.fowersStop();
   }
}
