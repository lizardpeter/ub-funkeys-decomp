class utils.storages.dataSet.CDataSetMilestone
{
   var id;
   var mes;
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
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"txt",true);
      this.mes = _loc4_.firstChild != null ? _loc4_.firstChild.nodeValue.toString().toUpperCase() : "";
      var _loc3_ = {id:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"id",""),ord:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"ord","").split("_")[1],name:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"name",""),url:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"url",""),mes:this.mes,zone:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"zone",""),voice:utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"voice",""),time:utils.xml.CXMLUtils.getAttributeAsNumber(_loc2_,"t",30)};
      this.slider_arr.push(_loc3_);
      this.xmlData.appendChild(_loc2_);
      return _loc3_;
   }
   function updateXML(__ord, __txt, __name)
   {
      var _loc3_ = this.slider_arr.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.slider_arr[_loc2_].ord == __ord)
         {
            this.slider_arr[_loc2_].mes = __txt;
            this.slider_arr[_loc2_].name = __name;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getSlideArray(Void)
   {
      return this.slider_arr;
   }
}
