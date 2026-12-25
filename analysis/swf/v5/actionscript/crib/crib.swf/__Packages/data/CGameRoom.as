class data.CGameRoom extends data.CDataObject
{
   var iconurl;
   var id;
   var name;
   var setAccess;
   var xmlData;
   function CGameRoom(dataMng, xml)
   {
      super(dataMng);
      this.id = "";
      this.name = "";
      this.iconurl = "";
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
