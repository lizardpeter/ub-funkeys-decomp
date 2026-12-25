class arkadium.SharedObjectManager
{
   function SharedObjectManager()
   {
   }
   function onInitialize(sSOName)
   {
      this._cSharedObject = SharedObject.getLocal(sSOName);
   }
   function saveData(sDataName, oDataValue) /*: 4 3 2 */
   {
      this._cSharedObject.data[sDataName] = oDataValue;
      this._cSharedObject.flush();
   }
   function loadData(sDataName)
   {
      return this._cSharedObject.data[sDataName];
   }
}
