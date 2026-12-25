class data.CDataObject
{
   function CDataObject(Void)
   {
      this._aAccess = new Array();
   }
   function setAccess(xAccess)
   {
      this._xAccess = xAccess;
      var _loc4_ = this._xAccess.childNodes.length;
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         _loc3_ = this._xAccess.childNodes[_loc2_].attributes.id != null ? this._xAccess.childNodes[_loc2_].attributes.id : this._xAccess.childNodes[_loc2_].attributes.type;
         this._aAccess.push(_loc3_);
      }
   }
   function getAccess(Void)
   {
      return this._aAccess;
   }
   function checkAccess(sId)
   {
      var _loc3_ = this._aAccess.length;
      if(_loc3_ == 0)
      {
         return true;
      }
      if(sId == null || sId == "")
      {
         return false;
      }
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         if(this._aAccess[_loc2_] == sId)
         {
            return true;
         }
      }
      return false;
   }
   function getRandomID(Void)
   {
      return this._aAccess[Math.floor(Math.random() * this._aAccess.length)];
   }
}
