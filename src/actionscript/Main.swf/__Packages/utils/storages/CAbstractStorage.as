class utils.storages.CAbstractStorage
{
   function CAbstractStorage(Void)
   {
   }
   static function setData(objTarget, strTargetPath, objData) /*: 6 3 5 4 */
   {
      var _loc2_ = strTargetPath.split(".");
      for(var _loc1_ = 0; _loc1_ < _loc2_.length - 1; _loc1_++)
      {
         if(objTarget[_loc2_[_loc1_]] == null)
         {
            objTarget[_loc2_[_loc1_]] = new Object();
         }
         objTarget = objTarget[_loc2_[_loc1_]];
      }
      objTarget[_loc2_[_loc2_.length - 1]] = objData;
   }
   static function getData(objTarget, strTargetPath, objDefaultData) /*: 6 2 5 4 */
   {
      var _loc3_ = strTargetPath.split(".");
      for(var _loc1_ = 0; _loc1_ < _loc3_.length; _loc1_++)
      {
         objTarget = objTarget[_loc3_[_loc1_]];
         if(objTarget == null)
         {
            return objDefaultData;
         }
      }
      return objTarget;
   }
   static function deleteData(objTarget, strTargetPath)
   {
      var _loc2_ = strTargetPath.split(".");
      for(var _loc1_ = 0; _loc1_ < _loc2_.length - 1; _loc1_++)
      {
         if(objTarget[_loc2_[_loc1_]] == null)
         {
            return;
         }
         objTarget = objTarget[_loc2_[_loc1_]];
      }
      objTarget[_loc2_[_loc2_.length - 1]] = null;
   }
}
