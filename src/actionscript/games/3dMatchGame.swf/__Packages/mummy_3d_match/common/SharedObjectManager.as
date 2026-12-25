class mummy_3d_match.common.SharedObjectManager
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
   function clearData()
   {
      this._cSharedObject.clear();
   }
   function loadOrSetDefaultData(sDataName, oDataDefaultValue)
   {
      trace(this.loadData(sDataName) + "   " + sDataName);
      if(this.loadData(sDataName) == undefined)
      {
         this.saveData(sDataName, oDataDefaultValue);
         return oDataDefaultValue;
      }
      else
      {
         return this.loadData(sDataName);
      }
   }
}
