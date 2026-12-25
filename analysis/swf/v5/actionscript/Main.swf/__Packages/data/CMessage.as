class data.CMessage
{
   var desc;
   var id;
   var message;
   var xmlData;
   function CMessage(xml)
   {
      this.id = "";
      this.message = "";
      this.desc = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(xml,"txt",this.message).toUpperCase();
      var _loc3_;
      var _loc2_;
      if(_loc4_.indexOf("\\") != -1)
      {
         this.message = "";
         _loc3_ = 0;
         while(true)
         {
            _loc2_ = _loc4_.indexOf("\\",_loc3_);
            if(_loc2_ == -1)
            {
               this.message += " \n" + _loc4_.substring(_loc3_).toUpperCase();
               break;
            }
            this.message += (this.message != "" ? " \n" : "") + _loc4_.substring(_loc3_,_loc2_).toUpperCase();
            _loc3_ = _loc2_ + 2;
         }
      }
      else
      {
         this.message = _loc4_;
      }
   }
   function toString(Void)
   {
      return "Data:CMessage: >> " + this.id + "|" + this.message;
   }
}
