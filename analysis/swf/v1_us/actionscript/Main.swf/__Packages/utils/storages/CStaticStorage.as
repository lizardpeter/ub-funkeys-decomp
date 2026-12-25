class utils.storages.CStaticStorage extends utils.storages.CAbstractStorage
{
   static var objStaticStorage = new Object();
   function CStaticStorage(Void)
   {
      super();
   }
   static function setData(strTargetPath, objData)
   {
      utils.storages.CAbstractStorage.setData(objStaticStorage,strTargetPath,objData);
   }
   static function getData(strTargetPath, objDefaultData)
   {
      return utils.storages.CAbstractStorage.getData(objStaticStorage,strTargetPath,objDefaultData);
   }
   static function deleteData(strTargetPath)
   {
      utils.storages.CAbstractStorage.deleteData(objStaticStorage,strTargetPath);
   }
}
