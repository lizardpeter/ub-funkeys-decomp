class arkadium.SharedObjectManager
{
   var _cSharedObject;
   function SharedObjectManager()
   {
   }
   function onInitialize(sSOName)
   {
      this._cSharedObject = SharedObject.getLocal(sSOName);
   }
   function saveData(sDataName, oDataValue)
   {
      this._cSharedObject.data[sDataName] = oDataValue;
      this._cSharedObject.flush();
   }
   function loadData(sDataName)
   {
      return this._cSharedObject.data[sDataName];
   }
}
