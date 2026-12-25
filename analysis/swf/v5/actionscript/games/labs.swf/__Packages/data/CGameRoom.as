class data.CGameRoom extends data.CDataObject
{
   var chat;
   var iconurl;
   var id;
   var name;
   var xmlData;
   function CGameRoom(xml)
   {
      super();
      this.id = "";
      this.name = "";
      this.iconurl = "";
      this.chat = false;
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name",this.name).toUpperCase();
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"iconurl",this.iconurl);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(xml,"access",true);
      if(_loc3_ != null)
      {
         this.setAccess(_loc3_);
      }
   }
}
