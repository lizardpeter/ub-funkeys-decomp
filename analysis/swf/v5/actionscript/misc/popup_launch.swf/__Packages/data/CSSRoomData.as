class data.CSSRoomData extends data.CDataObject
{
   var id;
   var time;
   var type;
   var xmlData;
   function CSSRoomData(xml)
   {
      super();
      this.id = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      this.type = utils.xml.CXMLUtils.getAttributeAsString(xml,"type","1");
      this.time = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"ct",0);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(xml,"access",true);
      if(_loc3_ != null)
      {
         this.setAccess(_loc3_);
      }
   }
}
