class crib.layouts.CLayout extends MovieClip
{
   var data_xml;
   var door_1_mc;
   var door_2_mc;
   var door_3_mc;
   var floor_mc;
   var floor_xml;
   var hitFloor_mc;
   var hitObj;
   var hitTrim_mc;
   var hitWall_arr;
   var owner;
   var root;
   var trim_mc;
   var trim_xml;
   var wallXml_arr;
   var wall_arr;
   function CLayout(Void)
   {
      super();
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.owner = this._parent;
   }
   function init(Void)
   {
      this.door_1_mc.t = "d";
      this.door_1_mc.w = 32;
      this.door_2_mc.t = "d";
      this.door_2_mc.w = 32;
      this.door_3_mc.t = "d";
      this.door_3_mc.w = 32;
   }
   function parseXML(__xml)
   {
      var _loc4_ = this.root.User;
      this.data_xml = __xml;
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(__xml,"walls",true);
      if(_loc5_ == null)
      {
         _loc4_.addNewNode(__xml,"walls");
      }
      this.wallXml_arr = utils.xml.CXMLUtils.findChildrenByName(_loc5_,"wall",true);
      var _loc2_;
      var _loc3_;
      if(this.wallXml_arr.length < 1)
      {
         _loc2_ = 0;
         while(_loc2_ < this.wall_arr.length)
         {
            _loc3_ = _loc4_.addNewNode(_loc5_,"wall");
            _loc3_.attributes.id = _loc2_;
            _loc3_.attributes.fill = "";
            _loc2_ = _loc2_ + 1;
         }
      }
      this.trim_xml = utils.xml.CXMLUtils.findChildByName(__xml,"trim",true);
      if(this.trim_xml == null)
      {
         _loc4_.addNewNode(__xml,"trim");
      }
      this.floor_xml = utils.xml.CXMLUtils.findChildByName(__xml,"floor",true);
      if(this.floor_xml == null)
      {
         _loc4_.addNewNode(__xml,"floor");
      }
      this.fillLayout();
   }
   function fillLayout(Void)
   {
      this.fillTrim(this.trim_xml.attributes.fill);
      var _loc2_ = 0;
      while(_loc2_ < this.wallXml_arr.length)
      {
         this.fillWall(this.wallXml_arr[_loc2_].attributes.fill,_loc2_);
         _loc2_ = _loc2_ + 1;
      }
      this.fillFloor(this.floor_xml.attributes.fill);
   }
   function checkHitTest(__x, __y)
   {
      this.hitObj = null;
      if(this.hitTrim_mc.hitTest(__x,__y,true))
      {
         this.hitObj = new Object({loc:"trim",fun:"fillTrim"});
         return this;
      }
      var _loc4_ = this.hitWall_arr.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.hitWall_arr[_loc2_].hitTest(__x,__y,true))
         {
            this.hitObj = new Object({loc:"wall",fun:"fillWall",id:_loc2_});
            return this;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(this.hitFloor_mc.hitTest(__x,__y,true))
      {
         this.hitObj = new Object({loc:"floor",fun:"fillFloor"});
         return this;
      }
      return null;
   }
   function isMcHitWall(__mc)
   {
      var _loc3_ = this.hitWall_arr.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.hitWall_arr[_loc2_].hitTest(__mc.hit_mc))
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function fillWall(__fill, __id)
   {
      this.wallXml_arr[__id].attributes.fill = __fill;
      var _loc6_ = this.wall_arr[__id];
      var _loc7_ = _loc6_.length;
      var _loc4_ = 0;
      var _loc2_;
      while(_loc4_ < _loc7_)
      {
         _loc2_ = _loc6_[_loc4_];
         if(__fill.substr(0,2) == "0x")
         {
            if(_loc2_.t == "w")
            {
               this.fillColorWall(_loc2_,__fill);
            }
            if(_loc2_.t == "c")
            {
               this.fillColorCorner(_loc2_,__fill);
            }
            if(_loc2_.t == "d")
            {
               this.fillColorDoor(_loc2_,__fill);
            }
         }
         else
         {
            if(_loc2_.t == "w")
            {
               this.fillPaternWall(_loc2_,__fill,__id);
            }
            if(_loc2_.t == "c")
            {
               this.fillPaternCorner(_loc2_,__fill,__id);
            }
            if(_loc2_.t == "d")
            {
               this.fillPaternDoor(_loc2_,__fill,__id);
            }
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function fillTrim(__fill)
   {
      this.trim_xml.attributes.fill = __fill;
      if(__fill.substr(0,2) == "0x")
      {
         this.fillColorTRIM(this.trim_mc,__fill);
      }
   }
   function fillFloor(__fill)
   {
      this.floor_xml.attributes.fill = __fill;
      if(__fill.substr(0,2) == "0x")
      {
         this.fillColorFloor(this.floor_mc,__fill);
      }
      else
      {
         this.fillPaternFloor(this.floor_mc,__fill);
      }
   }
   function fillColorWall(__mc, __color)
   {
      this.fillColor(__mc,__color,__mc.w,350);
   }
   function fillPaternWall(__mc, __url, __id)
   {
      var _loc2_ = __id % 2 != 0 ? -0.5 : 0.5;
      this.fillBm(__mc,__url,__mc.w,350,_loc2_);
   }
   function fillColorDoor(__mc, __color)
   {
      this.fillColor(__mc,__color,__mc.w,100);
   }
   function fillPaternDoor(__mc, __url)
   {
      this.fillBm(__mc,__url,__mc.w,100);
   }
   function fillColorCorner(__mc, __color)
   {
      this.fillColor(__mc,__color,__mc.w,350);
   }
   function fillPaternCorner(__mc, __url)
   {
      var _loc3_ = __url.split(".png");
      var _loc4_ = _loc3_[0] + __mc.c + ".png";
      this.fillBm(__mc,_loc4_,__mc.w,350);
   }
   function fillColorFloor(__mc, __color)
   {
      this.fillColor(__mc,__color,800,600);
   }
   function fillPaternFloor(__mc, __url)
   {
      var _loc2_ = new flash.geom.Matrix();
      _loc2_.rotate(0.7853981633974483);
      _loc2_.scale(1.5,0.75);
      this.fillBm(__mc,__url,800,600,null,_loc2_);
   }
   function fillColorTRIM(__mc, __color)
   {
      this.fillColor(__mc,__color,800,400);
      return undefined;
   }
   function fillBm(__mc, __url, __width, __height, __b, __matrix)
   {
      __mc.bmp_fill_mc.removeMovieClip();
      var _loc1_;
      if(__matrix == null)
      {
         _loc1_ = new flash.geom.Matrix();
         _loc1_.b -= __b != null ? __b : 0;
      }
      else
      {
         _loc1_ = __matrix;
      }
      var _loc2_ = __mc.createEmptyMovieClip("bmp_fill_mc",1);
      var _loc6_ = new controls.bmpdLoader.CBmDataLoader(_loc2_,__url,__width,__height,_loc1_);
   }
   function fillColor(__mc, __color, __width, __height)
   {
      __mc.bmp_fill_mc.removeMovieClip();
      var _loc1_ = __mc.createEmptyMovieClip("bmp_fill_mc",1);
      var _loc2_ = parseInt(__color);
      _loc1_.beginFill(_loc2_);
      _loc1_.moveTo(0,0);
      _loc1_.lineTo(__width,0);
      _loc1_.lineTo(__width,__height);
      _loc1_.lineTo(0,__height);
      _loc1_.lineTo(0,0);
      _loc1_.endFill();
   }
}
