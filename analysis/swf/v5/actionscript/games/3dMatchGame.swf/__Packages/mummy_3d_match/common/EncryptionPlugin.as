class mummy_3d_match.common.EncryptionPlugin
{
   var _sEncryptionName;
   function EncryptionPlugin()
   {
      this._sEncryptionName = "none";
   }
   function registerAlgorithm(pPluginInstance, sEncryptionName)
   {
      this._sEncryptionName = sEncryptionName;
   }
   function onInitialize()
   {
   }
   function parseVariables(oDecryptionObject, sParams, sKey)
   {
      var _loc3_ = new Array();
      _loc3_ = sParams.split("&");
      var _loc2_ = 0;
      var _loc1_;
      while(_loc2_ < _loc3_.length)
      {
         _loc1_ = new Array();
         _loc1_ = _loc3_[_loc2_].split("=");
         oDecryptionObject[_loc1_[0]] = _loc1_[1];
         _level0[_loc1_[0]] = _loc1_[1];
         _loc2_ = _loc2_ + 1;
      }
      oDecryptionObject.params = null;
   }
   function getEPluginName()
   {
      return this._sEncryptionName;
   }
}
