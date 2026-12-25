class mummy_3d_match.common.FlashVars
{
   function FlashVars(cMainRoot)
   {
      this._cMain = cMainRoot;
      this._smcStage = this._cMain._mcStage;
      this.testAndHandleDecryption();
      this.generateStandardVars();
   }
   function generateStandardVars()
   {
      var _loc3_ = new Array();
      var _loc4_ = "";
      _loc3_ = this._smcStage._url.split("/");
      for(var _loc2_ = 0; _loc2_ < _loc3_.length - 1; _loc2_++)
      {
         _loc4_ += _loc3_[_loc2_] + "/";
      }
      this.overWriteUndefinedVar("baseURL", _loc4_);
   }
   function testAndHandleDecryption()
   {
      if(this.getData("params") != undefined)
      {
         this._cMain._cEncryptionManager.decryptParams(this._smcStage, this.getData("params"));
      }
   }
   function getData(sVariableName)
   {
      return this._smcStage[sVariableName];
   }
   function overWriteUndefinedVar(sVarName, oValue)
   {
      if(this.getData(sVarName) == undefined)
      {
         this.setData(sVarName, oValue);
      }
   }
   function setData(sVarName, oValue) /*: 4 3 2 */
   {
      this._smcStage[sVarName] = oValue;
   }
}
