class utils.storages.dataSet.CDataSetMilestone
{
   var id;
   var slider_arr;
   var xmlData;
   function CDataSetMilestone(__xml, __id)
   {
      var _loc2_ = new XML("<slide />");
      this.xmlData = utils.xml.CXMLUtils.findChildByName(_loc2_,"slide",true);
      this.xmlData.attributes.id = __id;
      this.id = __id;
      this.slider_arr = new Array();
      this.parseXML(__xml);
   }
   function parseXML(__xmlA)
   {
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(new XML(__xmlA),"slide",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"txt",true);
      var _loc6_ = _loc3_.firstChild != null ? _loc3_.firstChild.nodeValue.toString().toUpperCase() : "";
      var _loc4_ = {ord:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"ord","").split("_")[1],url:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"url",""),mes:_loc6_,zone:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"zone",""),voice:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"voice","")};
      this.slider_arr.push(_loc4_);
      this.xmlData.appendChild(_loc2_);
   }
   function updateXML(__ord, __txt)
   {
      var _loc3_ = this.slider_arr.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.slider_arr[_loc2_].ord == __ord)
         {
            this.slider_arr[_loc2_].mes = __txt;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
