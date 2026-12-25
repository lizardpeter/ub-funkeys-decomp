class mummy_3d_match.common.EncryptionManager
{
   var _aEncryptionPlugins;
   var _sEcryptionType;
   var _sKey = "sjri5jf85jdor560";
   function EncryptionManager()
   {
      this._aEncryptionPlugins = new Array();
   }
   function onInitialize(aEPluginsToInitialize, sDefaultEncryption)
   {
      this._sEcryptionType = sDefaultEncryption;
      var _loc2_ = 0;
      while(_loc2_ < aEPluginsToInitialize.length)
      {
         if(aEPluginsToInitialize[_loc2_] == "TEA")
         {
            this._aEncryptionPlugins[_loc2_] = new mummy_3d_match.common.TEAEncryption();
         }
         else if(aEPluginsToInitialize[_loc2_] == "MD5")
         {
            this._aEncryptionPlugins[_loc2_] = new mummy_3d_match.common.MD5Encryption();
         }
         this._aEncryptionPlugins[_loc2_].onInitialize();
         _loc2_ = _loc2_ + 1;
      }
   }
   function decryptParams(oDecryptionObject_obj, sParams)
   {
      this.getEPluginInstance(this._sEcryptionType).decryptAndParse(oDecryptionObject_obj,sParams,this._sKey);
   }
   function encryptParams(dParams)
   {
      return this.getEPluginInstance(this._sEcryptionType).encrypt(dParams,this._sKey);
   }
   function getEPluginInstance(sEPluginName)
   {
      var _loc2_ = 0;
      while(_loc2_ < this._aEncryptionPlugins.length)
      {
         if(sEPluginName + "_ENCRYPTION" == this._aEncryptionPlugins[_loc2_].getEPluginName())
         {
            return this._aEncryptionPlugins[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
}
