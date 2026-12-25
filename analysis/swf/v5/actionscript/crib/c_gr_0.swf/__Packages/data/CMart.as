class data.CMart extends data.CDataObject
{
   var aItems;
   var currency;
   var id;
   var nShowItems;
   var setAccess;
   var url;
   var xmlData;
   function CMart(dataMng, xml)
   {
      super(dataMng);
      this.id = "";
      this.url = "";
      this.currency = "coins";
      this.nShowItems = 0;
      this.aItems = new Array();
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"id",this.id);
      this.url = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"url",this.url);
      this.currency = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"currency",this.currency);
      this.nShowItems = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlData,"show-items",this.nShowItems);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"items",true);
      this.aItems = utils.xml.CXMLUtils.findChildrenByName(_loc3_,"item",true);
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"access",true);
      if(_loc2_ != null)
      {
         this.setAccess(_loc2_);
      }
   }
}
