class CMessageMng
{
   function CMessageMng(__owner)
   {
      this.owner = __owner;
   }
   function init(Void)
   {
      this.objDataSet = <utils.storages.dataSet.CDataSet>(utils.storages.CStaticStorage.getData("GAME_DATA"));
   }
   function getMsgById(__id, __params)
   {
      var _loc8_ = this.objDataSet.getMessageData(__id);
      if(_loc8_ == null)
      {
         return "";
      }
      var _loc4_ = _loc8_.message;
      if(__params == null)
      {
         return _loc4_;
      }
      var _loc7_ = __params.length;
      for(var _loc2_ = 0; _loc2_ < _loc7_; _loc2_++)
      {
         _loc5_ = "%" + (_loc2_ + 1);
         _loc3_ = _loc4_.indexOf(_loc5_);
         if(_loc3_ >= 0)
         {
            _loc4_ = _loc4_.substr(0, _loc3_) + __params[_loc2_] + _loc4_.substr(_loc3_ + _loc5_.length);
         }
      }
      return _loc4_;
   }
}
