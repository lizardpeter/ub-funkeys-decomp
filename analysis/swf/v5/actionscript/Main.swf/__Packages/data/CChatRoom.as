class data.CChatRoom extends data.CDataObject
{
   var chat;
   var iconurl;
   var id;
   var name;
   var setAccess;
   var xmlData;
   function CChatRoom(dataMng, xml)
   {
      super(dataMng);
      this.id = "";
      this.name = "";
      this.iconurl = "";
      this.chat = true;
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
