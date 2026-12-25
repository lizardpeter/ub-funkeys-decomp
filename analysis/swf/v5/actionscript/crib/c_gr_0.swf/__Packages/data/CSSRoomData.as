class data.CSSRoomData extends data.CDataObject
{
   var help;
   var id;
   var setAccess;
   var time;
   var type;
   var xmlData;
   function CSSRoomData(dataMng, xml)
   {
      super(dataMng);
      this.id = "";
      this.type = "";
      this.help = "";
      this.time = 0;
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      this.type = utils.xml.CXMLUtils.getAttributeAsString(xml,"type","1");
      this.time = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"ct",0);
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(xml,"txt",true);
      this.help = _loc4_ != null ? _loc4_.firstChild.nodeValue.toString().toUpperCase() : this.help;
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(xml,"access",true);
      if(_loc3_ != null)
      {
         this.setAccess(_loc3_);
      }
   }
}
