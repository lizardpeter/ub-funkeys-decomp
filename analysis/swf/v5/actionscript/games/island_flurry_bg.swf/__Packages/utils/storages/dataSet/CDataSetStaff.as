class utils.storages.dataSet.CDataSetStaff
{
   var busy;
   var cat;
   var cost;
   var fill;
   var frame;
   var frame_arr;
   var iconurl;
   var id;
   var is_owner;
   var loc;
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
   var stock_rotation;
   var type;
   var type_cat;
   var xml;
   var lastTime = 0;
   var nextTime = 0;
   var isPaint = false;
   function CDataSetStaff(xml)
   {
      this.generateFrameArr();
      this.xml = xml;
      this.parseXML(xml);
   }
   function generateFrameArr(Void)
   {
      this.frame_arr = new Array();
      this.frame_arr.a = 1;
      this.frame_arr.b = 2;
      this.frame_arr.c = 3;
      this.frame_arr.d = 4;
      this.frame_arr.e = 5;
      this.frame_arr.f = 6;
      this.frame_arr.g = 7;
      this.frame_arr.h = 8;
      this.frame_arr.i = 9;
      this.frame_arr.j = 10;
      this.frame_arr.k = 11;
      this.frame_arr.l = 12;
      this.frame_arr.m = 13;
      this.frame_arr.n = 14;
      this.frame_arr.o = 15;
      this.frame_arr.p = 16;
      this.frame_arr.q = 17;
      this.frame_arr.r = 18;
      this.frame_arr.s = 19;
      this.frame_arr.t = 20;
      this.frame_arr.u = 21;
      this.frame_arr.v = 22;
      this.frame_arr.w = 23;
      this.frame_arr.x = 24;
      this.frame_arr.y = 25;
      this.frame_arr.z = 26;
      this.frame_arr.aa = 27;
      this.frame_arr.bb = 27;
      this.frame_arr.cc = 27;
      this.frame_arr.dd = 28;
      this.frame_arr.ee = 29;
   }
   function parseXML(xml)
   {
      this.id = utils.xml.CXMLUtils.getAttributeAsString(xml,"id","");
      this.sid = utils.xml.CXMLUtils.getAttributeAsString(xml,"sid","");
      this.cat = utils.xml.CXMLUtils.getAttributeAsString(xml,"cat","");
      this.type = utils.xml.CXMLUtils.getAttributeAsString(xml,"type","");
      this.loc = utils.xml.CXMLUtils.getAttributeAsString(xml,"loc","");
      this.name = utils.xml.CXMLUtils.getAttributeAsString(xml,"name","").toUpperCase();
      this.fill = utils.xml.CXMLUtils.getAttributeAsString(xml,"fill","");
      this.rarity = utils.xml.CXMLUtils.getAttributeAsString(xml,"rarity","0");
      this.iconurl = utils.xml.CXMLUtils.getAttributeAsString(xml,"iconurl","");
      this.cost = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"cost",0);
      this.offsetx = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"offsetx",0);
      this.offsety = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"offsety",0);
      this.scale = utils.xml.CXMLUtils.getAttributeAsNumber(xml,"scale",100);
      this.stock_rotation = utils.xml.CXMLUtils.getAttributeAsString(xml,"stock_rotation","0");
      this.put_1 = utils.xml.CXMLUtils.getAttributeAsBoolean(xml,"put_1",false);
      this.put_2 = utils.xml.CXMLUtils.getAttributeAsBoolean(xml,"put_2",false);
      this.is_owner = utils.xml.CXMLUtils.getAttributeAsBoolean(xml,"is_owner",false);
      this.no_busy = utils.xml.CXMLUtils.getAttributeAsBoolean(xml,"no_busy",false);
      var _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(xml,"put_area","");
      this.put_area = this.getArray(_loc6_);
      var _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(xml,"busy","0:0");
      this.busy = this.getArray(_loc7_);
      if(this.type == 0)
      {
         this.type_cat = "paint";
         this.isPaint = true;
      }
      else if(this.type == 1)
      {
         this.type_cat = "waf";
         this.isPaint = true;
      }
      else
      {
         this.isPaint = false;
      }
      var _loc5_ = "";
      var _loc2_ = this.id.length - 1;
      var _loc3_;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.id.substr(_loc2_);
         if(!isNaN(parseInt(_loc3_)))
         {
            break;
         }
         _loc5_ = _loc3_;
         _loc2_ = _loc2_ - 1;
      }
      this.sid = this.id;
      this.xml.attributes.sid = this.sid;
      this.xml.attributes.rarity = this.rarity;
      this.frame = _loc5_ != "" ? this.frame_arr[_loc5_] : 1;
   }
   function getArray(s_arr)
   {
      var _loc6_ = new Array();
      var _loc3_;
      var _loc7_;
      var _loc1_;
      var _loc2_;
      if(s_arr != undefined && s_arr != "")
      {
         _loc3_ = s_arr.split(",");
         _loc7_ = _loc3_.length;
         _loc1_ = 0;
         while(_loc1_ < _loc7_)
         {
            if(_loc3_[_loc1_] != undefined && _loc3_[_loc1_] != "")
            {
               _loc2_ = _loc3_[_loc1_].split(":");
               _loc6_.push({x:parseInt(_loc2_[0]),y:parseInt(_loc2_[1])});
            }
            _loc1_ = _loc1_ + 1;
         }
      }
      return _loc6_;
   }
   function updateXML(__name)
   {
      this.name = __name;
      this.xml.attributes.name = __name;
   }
}
