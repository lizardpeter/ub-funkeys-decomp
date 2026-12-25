class utils.storages.CAbstractStorage
{
   function CAbstractStorage(Void)
   {
   }
   static function setData(objTarget, strTargetPath, objData)
   {
      var _loc2_ = strTargetPath.split(".");
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length - 1)
      {
         if(objTarget[_loc2_[_loc1_]] == null)
         {
            objTarget[_loc2_[_loc1_]] = new Object();
         }
         objTarget = objTarget[_loc2_[_loc1_]];
         _loc1_ = _loc1_ + 1;
      }
      objTarget[_loc2_[_loc2_.length - 1]] = objData;
   }
   static function getData(objTarget, strTargetPath, objDefaultData)
   {
      var _loc3_ = strTargetPath.split(".");
      var _loc1_ = 0;
      while(_loc1_ < _loc3_.length)
      {
         objTarget = objTarget[_loc3_[_loc1_]];
         if(objTarget == null)
         {
            return objDefaultData;
         }
         _loc1_ = _loc1_ + 1;
      }
      return objTarget;
   }
   static function deleteData(objTarget, strTargetPath)
   {
      var _loc2_ = strTargetPath.split(".");
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length - 1)
      {
         if(objTarget[_loc2_[_loc1_]] == null)
         {
            return undefined;
         }
         objTarget = objTarget[_loc2_[_loc1_]];
         _loc1_ = _loc1_ + 1;
      }
      objTarget[_loc2_[_loc2_.length - 1]] = null;
   }
}
