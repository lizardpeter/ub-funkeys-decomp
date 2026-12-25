class game.PowerMeter extends MovieClip
{
   var _cDM;
   var nPMBonusPerc = 1;
   var nPMCurBonus = 0;
   function PowerMeter()
   {
      super();
      this._cDM = game.DataManager.getInstance();
   }
   function update()
   {
      this.changeCurBonus();
      var _loc4_ = new Array(0,23,13,14);
      var _loc3_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < this.nPMCurBonus + 1)
      {
         _loc3_ += _loc4_[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
      var _loc6_ = 100 - this._cDM._aPegs.length / this._cDM.nAllPegs * 100;
      var _loc5_ = _loc6_ / this.nPMBonusPerc;
      var _loc8_ = Math.floor(_loc4_[this.nPMCurBonus + 1] * _loc5_);
      var _loc7_ = _loc3_ + _loc8_;
      this.gotoAndStop(_loc7_);
      if(_loc5_ > 1 && this._cDM.nPMMultiplier < 5)
      {
         this._cDM.nPMMultiplier++;
         this.nPMCurBonus = this.nPMCurBonus + 1;
      }
      this.nextFrame();
   }
   function releaseMeter()
   {
      this.gotoAndPlay("release");
   }
   function changeCurBonus()
   {
      var _loc2_;
      var _loc3_;
      _loc3_ = "_level" + String(this._cDM.nCurLevel);
      _loc2_ = this._cDM._oDataObj[_loc3_];
      if(this.nPMCurBonus == 0)
      {
         this.nPMBonusPerc = _loc2_.xPMSets.attributes.firstBonus;
      }
      else if(this.nPMCurBonus == 1)
      {
         this.nPMBonusPerc = _loc2_.xPMSets.attributes.secondBonus;
      }
      else if(this.nPMCurBonus == 2)
      {
         this.nPMBonusPerc = _loc2_.xPMSets.attributes.thirdBonus;
      }
      else if(this.nPMCurBonus == 3)
      {
      }
   }
   function reset()
   {
      this.nPMBonusPerc = 1;
      this.nPMCurBonus = 0;
      this.gotoAndStop(1);
   }
   function released()
   {
      this._cDM.nPMMultiplier = 0;
      this._parent.nextLevel();
   }
}
