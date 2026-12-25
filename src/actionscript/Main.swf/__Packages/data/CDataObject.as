class data.CDataObject
{
   function CDataObject(dataMng)
   {
      this._DataMng = dataMng;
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
   function getRandomID_NE(Void)
   {
      var _loc8_ = undefined;
      var _loc5_ = this._aAccess.slice();
      var _loc7_ = _loc5_.length;
      for(var _loc3_ = 0; _loc3_ < _loc7_; _loc3_++)
      {
         _loc4_ = Math.floor(Math.random() * _loc5_.length);
         _loc2_ = _loc5_[_loc4_];
         _loc6_ = this._DataMng.getFunkeyData(_loc2_);
         if(_loc6_.special == "0")
         {
            _loc8_ = _loc2_;
            break;
         }
         else
         {
            _loc5_.splice(_loc4_, 1);
         }
      }
      return _loc8_;
   }
}
