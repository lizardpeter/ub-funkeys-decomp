class utils.storages.dataSet.CDataSetMilestone
{
   function CDataSetMilestone(xml)
   {
      this.slider_arr = new Array();
      this.parseXML(xml);
   }
   function parseXML(xml) /*: 11 10 */
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml, "id", "");
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(xml, "slide", true);
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         _loc4_ = {ord: utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_], "ord", 0), url: utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_], "url", ""), mes: utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_], "mes", ""), zone: utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_], "zone", ""), voice: utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_], "voice", "")};
         this.slider_arr.push(_loc4_);
      }
   }
}
