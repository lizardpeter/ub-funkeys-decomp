class data.CHelp
{
   function CHelp(xml)
   {
      this.id = "";
      this.mes = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml, "id", this.id);
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(xml, "txt", true);
      this.mes = _loc2_.firstChild == null ? this.mes : String(_loc2_.firstChild.nodeValue).toUpperCase();
   }
}
