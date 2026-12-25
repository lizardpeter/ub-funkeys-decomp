class utils.storages.dataSet.CDataSetHelps
{
   var id;
   var mes;
   var xmlData;
   function CDataSetHelps(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(xml,"txt",true);
      this.mes = _loc2_.firstChild != null ? _loc2_.firstChild.nodeValue.toString().toUpperCase() : "";
   }
   function updateXML(__txt)
   {
      this.mes = __txt;
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"txt",true);
      _loc2_.firstChild.nodeValue = _loc2_.firstChild != null ? __txt : "";
   }
}
