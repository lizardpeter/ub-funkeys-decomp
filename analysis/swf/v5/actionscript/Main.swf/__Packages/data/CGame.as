class data.CGame extends data.CDataObject
{
   var a1plugin_url;
   var as3;
   var assetsurl;
   var chat;
   var help;
   var iconurl;
   var id;
   var mp;
   var name;
   var pid;
   var prev;
   var sPID;
   var series;
   var ug;
   var url;
   var xmlData;
   var zone;
   function CGame(dataMng, xml)
   {
      super(dataMng);
      this.id = "";
      this.url = "";
      this.name = "";
      this.prev = "";
      this.iconurl = "";
      this.help = "";
      this.as3 = "";
      this.ug = "";
      this.assetsurl = "";
      this.mp = "0";
      this.a1plugin_url = "";
      this.pid = "";
      this.sPID = "";
      this.zone = "";
      this.series = "1";
      this.chat = false;
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      this.url = utils.xml.CXMLUtils.getAttributeAsString(xml,"url",this.url);
      this.prev = utils.xml.CXMLUtils.getAttributeAsString(xml,"prev",this.prev);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name",this.name).toUpperCase();
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"iconurl",this.iconurl);
      this.as3 = utils.xml.CXMLUtils.getAttributeAsString(xml,"as3",this.as3);
      this.ug = utils.xml.CXMLUtils.getAttributeAsString(xml,"ug",this.ug);
      this.assetsurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"assetsurl",this.assetsurl);
      this.mp = utils.xml.CXMLUtils.getAttributeAsString(xml,"mp",this.mp);
      this.a1plugin_url = utils.xml.CXMLUtils.getAttributeAsString(xml,"a1p",this.a1plugin_url);
      this.pid = utils.xml.CXMLUtils.getAttributeAsString(xml,"pid",this.pid);
      if(this.mp == "1" && this.pid != "")
      {
         this.sPID = String(utils.storages.CStaticStorage.getData(this.pid));
      }
      this.zone = utils.xml.CXMLUtils.getAttributeAsString(xml,"zone",this.zone);
      this.series = utils.xml.CXMLUtils.getAttributeAsString(xml,"series",this.series);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(xml,"access",true);
      if(_loc3_ != null)
      {
         this.setAccess(_loc3_);
      }
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(xml,"txt",true);
      this.help = _loc4_ != null ? _loc4_.firstChild.nodeValue.toString().toUpperCase() : this.help;
   }
}
