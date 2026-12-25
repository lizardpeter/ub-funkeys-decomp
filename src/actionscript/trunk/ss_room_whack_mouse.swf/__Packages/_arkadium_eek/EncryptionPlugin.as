class _arkadium_eek.EncryptionPlugin
{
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
      var _loc4_ = new Array();
      _loc4_ = sParams.split("&");
      for(var _loc3_ = 0; _loc3_ < _loc4_.length; _loc3_++)
      {
         _loc2_ = new Array();
         _loc2_ = _loc4_[_loc3_].split("=");
         oDecryptionObject[_loc2_[0]] = _loc2_[1];
         _root[_loc2_[0]] = _loc2_[1];
      }
   }
   function getEPluginName()
   {
      return this._sEncryptionName;
   }
}
