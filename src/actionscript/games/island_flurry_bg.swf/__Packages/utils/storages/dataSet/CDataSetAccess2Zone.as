class utils.storages.dataSet.CDataSetAccess2Zone
{
   function CDataSetAccess2Zone(xml)
   {
      this.parseXML(xml);
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml, "name", "");
      this.xmlData = xml;
      this.access_array = new Array();
      for(var _loc2_ = 0; _loc2_ < xml.childNodes.length; _loc2_++)
      {
         if(xml.childNodes[_loc2_].nodeName.toLowerCase() == "bitty")
         {
            this.access_array.push(xml.childNodes[_loc2_].attributes.type);
         }
      }
   }
}
