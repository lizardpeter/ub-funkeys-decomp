class data.CSSRoomData extends data.CDataObject
{
   var id;
   var name;
   var xmlData;
   function CSSRoomData(xml)
   {
      super();
      this.id = "";
      this.name = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name",this.name).toUpperCase();
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(xml,"access",true);
      if(_loc2_ != null)
      {
         this.setAccess(_loc2_);
      }
   }
}
