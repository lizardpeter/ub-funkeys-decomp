class utils.storages.CStaticStorage extends utils.storages.CAbstractStorage
{
   static var objStaticStorage = new Object();
   function CStaticStorage(Void)
   {
      super();
   }
   static function setData(strTargetPath, objData) /*: 3 2 1 */
   {
      utils.storages.CAbstractStorage.setData(utils.storages.CStaticStorage.objStaticStorage, strTargetPath, objData);
   }
   static function getData(strTargetPath, objDefaultData)
   {
      return utils.storages.CAbstractStorage.getData(utils.storages.CStaticStorage.objStaticStorage, strTargetPath, objDefaultData);
   }
   static function deleteData(strTargetPath)
   {
      utils.storages.CAbstractStorage.deleteData(utils.storages.CStaticStorage.objStaticStorage, strTargetPath);
   }
}
