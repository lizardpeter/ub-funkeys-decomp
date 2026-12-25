class data.CItem
{
   var _DataMng;
   var ani;
   var busy;
   var cat;
   var cost;
   var currency;
   var fill;
   var frame;
   var iconurl;
   var id;
   var info;
   var isFillAll;
   var isPaint;
   var is_owner;
   var loc;
   var m_x;
   var m_y;
   var name;
   var no_busy;
   var offsetx;
   var offsety;
   var put_1;
   var put_2;
   var put_area;
   var rarity;
   var scale;
   var sid;
   var trunk;
   var type;
   var uid;
   var xmlData;
   function CItem(xml, dataMng)
   {
      this._DataMng = dataMng;
      this.isPaint = false;
      this.isFillAll = 0;
      this.id = "";
      this.sid = "";
      this.cat = "";
      this.type = "";
      this.loc = "";
      this.name = "";
      this.fill = "";
      this.rarity = "0";
      this.iconurl = "";
      this.cost = 0;
      this.offsetx = 0;
      this.offsety = 0;
      this.m_x = null;
      this.m_y = null;
      this.scale = 100;
      this.put_1 = false;
      this.put_2 = false;
      this.is_owner = false;
      this.no_busy = false;
      this.trunk = false;
      this.ani = "0";
      this.info = "";
      this.currency = "";
      this.setData(xml);
   }
   function setData(xml)
   {
      this.xmlData = xml;
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id",this.id);
      this.cat = utils.xml.CXMLUtils.getAttributeAsString(xml,"cat",this.cat);
      this.loc = utils.xml.CXMLUtils.getAttributeAsString(xml,"loc",this.loc);
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name",this.name).toUpperCase();
      this.fill = utils.xml.CXMLUtils.getAttributeAsString(xml,"f",this.fill);
      this.rarity = utils.xml.CXMLUtils.getAttributeAsString(xml,"r",this.rarity);
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"i",this.iconurl);
      this.cost = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"cost",this.cost);
      this.offsetx = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"ox",this.offsetx);
      this.offsety = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"oy",this.offsety);
      this.m_x = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"m_x",this.m_x);
      this.m_y = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"m_y",this.m_y);
      this.ani = utils.xml.CXMLUtils.getAttributeAsString(xml,"ani",this.ani);
      this.currency = utils.xml.CXMLUtils.getAttributeAsString(xml,"cur",this.currency);
      this.info = utils.xml.CXMLUtils.findChildByName(xml,"info",true).firstChild.nodeValue;
      this.info = this.info != null ? String(this.info).toUpperCase() : "";
      this.put_1 = utils.xml.CXMLUtils.getAttributeAsBoolean(xml,"p1",this.put_1);
      this.put_2 = utils.xml.CXMLUtils.getAttributeAsBoolean(xml,"p2",this.put_2);
      this.isFillAll = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"fa",0);
      if(xml.attributes.pa != null)
      {
         this.put_area = this._DataMng.getArray(utils.xml.CXMLUtils.getAttributeAsString(xml,"pa",""));
      }
      else
      {
         this.put_area = new Array();
      }
      if(xml.attributes.busy != null)
      {
         this.busy = this._DataMng.getArray(utils.xml.CXMLUtils.getAttributeAsString(xml,"busy","0:0"));
      }
      else
      {
         this.busy = new Array();
      }
      this.no_busy = xml.attributes.busy == null || xml.attributes.busy == "";
      if(xml.attributes.type != null)
      {
         this.type = utils.xml.CXMLUtils.getAttributeAsString(xml,"type",this.type);
         if(this.type == "0")
         {
            this.isPaint = true;
         }
         else if(this.type == "1")
         {
            this.isPaint = true;
         }
         else if(xml.attributes.paint != null && xml.attributes.paint == "1")
         {
            this.isPaint = true;
         }
         else
         {
            this.isPaint = false;
         }
      }
      var _loc5_ = "";
      var _loc2_ = this.id.length - 1;
      var _loc4_;
      while(_loc2_ >= 0)
      {
         _loc4_ = this.id.substr(_loc2_);
         if(!isNaN(parseInt(_loc4_)))
         {
            break;
         }
         _loc5_ = _loc4_;
         _loc2_ = _loc2_ - 1;
      }
      this.sid = this.id;
      this.frame = _loc5_ != "" ? this._DataMng._aFrames[_loc5_] : 1;
      this.uid = parseInt(this.id);
      this.trunk = !(!isNaN(this.uid) && this.uid >= 70000) ? false : true;
   }
}
