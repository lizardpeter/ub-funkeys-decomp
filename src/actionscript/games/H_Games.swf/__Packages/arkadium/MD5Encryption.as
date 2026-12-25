class arkadium.MD5Encryption extends arkadium.EncryptionPlugin
{
   function MD5Encryption()
   {
      super.registerAlgorithm(this, "MD5_ENCRYPTION");
   }
   function encrypt(sSourceString, sSourceKey)
   {
      return null;
   }
   function decrypt(lDecryptionObject_obj, sSourceString, sSourceKey)
   {
   }
}
