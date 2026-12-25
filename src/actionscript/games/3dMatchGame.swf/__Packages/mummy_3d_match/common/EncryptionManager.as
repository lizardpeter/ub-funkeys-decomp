class mummy_3d_match.common.EncryptionManager
{
   var _sKey = "sjri5jf85jdor560";
   function EncryptionManager()
   {
      this._aEncryptionPlugins = new Array();
   }
   function onInitialize(aEPluginsToInitialize, sDefaultEncryption)
   {
      this._sEcryptionType = sDefaultEncryption;
      for(var _loc2_ = 0; _loc2_ < aEPluginsToInitialize.length; _loc2_++)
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
      }
   }
   function decryptParams(oDecryptionObject_obj, sParams) /*: 4 3 2 */
   {
      this.getEPluginInstance(this._sEcryptionType).decryptAndParse(oDecryptionObject_obj, sParams, this._sKey);
   }
   function encryptParams(dParams)
   {
      return this.getEPluginInstance(this._sEcryptionType).encrypt(dParams, this._sKey);
   }
   function getEPluginInstance(sEPluginName)
   {
      for(var _loc2_ = 0; _loc2_ < this._aEncryptionPlugins.length; _loc2_++)
      {
         if(sEPluginName + "_ENCRYPTION" == this._aEncryptionPlugins[_loc2_].getEPluginName())
         {
            return this._aEncryptionPlugins[_loc2_];
         }
      }
      return null;
   }
}
