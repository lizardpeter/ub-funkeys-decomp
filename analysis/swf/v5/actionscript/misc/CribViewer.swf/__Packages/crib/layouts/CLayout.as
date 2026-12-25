class crib.layouts.CLayout extends MovieClip
{
   var User;
   var data_xml;
   var door4_mc;
   var ex_arr;
   var fillAll_bln;
   var floorXml_arr;
   var floor_arr;
   var floor_mc;
   var garage_arr;
   var hitFloor_arr;
   var hitFloor_mc;
   var hitObj;
   var hitTrim_mc;
   var hitWall_arr;
   var loadBg_mc;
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
      this.User = this.root.User;
      this.owner = this._parent;
      this.fillAll_bln = false;
      this.garage_arr = new Array();
      this.ex_arr = new Array(419,434);
   }
   function checkLoading(Void)
   {
      this.loadBg_mc._visible = false;
      this.floor_arr = new Array(this.floor_mc);
      this.hitFloor_arr = new Array(this.hitFloor_mc);
      var _loc2_ = 1;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < 3)
      {
         _loc3_ = this["floor" + _loc2_.toString() + "_mc"];
         _loc4_ = this["hitFloor" + _loc2_.toString() + "_mc"];
         if(_loc3_ != null)
         {
            this.floor_arr.push(_loc3_);
         }
         if(_loc4_ != null)
         {
            this.hitFloor_arr.push(_loc4_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function init(Void)
   {
      var _loc2_ = 1;
      while(_loc2_ < 5)
      {
         this["door_" + _loc2_.toString() + "_mc"].t = "d";
         this["door_" + _loc2_.toString() + "_mc"].w = 32;
         _loc2_ = _loc2_ + 1;
      }
      this.checkLoading();
   }
   function parseXML(__xml)
   {
      this.data_xml = __xml;
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(__xml,"walls",true);
      if(_loc8_ == null)
      {
         _loc8_ = this.User.addNewNode(__xml,"walls");
      }
      this.wallXml_arr = utils.xml.CXMLUtils.findChildrenByName(_loc8_,"wall",true);
      var _loc2_;
      var _loc4_;
      if(this.wallXml_arr.length < 1)
      {
         _loc2_ = 0;
         while(_loc2_ < this.wall_arr.length)
         {
            _loc4_ = this.User.addNewNode(_loc8_,"wall");
            _loc4_.attributes.id = _loc2_;
            _loc4_.attributes.fill = "";
            _loc2_ = _loc2_ + 1;
         }
      }
      this.trim_xml = utils.xml.CXMLUtils.findChildByName(__xml,"trim",true);
      if(this.trim_xml == null)
      {
         this.trim_xml = this.User.addNewNode(__xml,"trim");
         this.trim_xml.attributes.fill = "";
      }
      this.floorXml_arr = new Array();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(__xml,"floor",true);
      if(_loc3_.length == 1 && _loc3_[0].attributes.id == null)
      {
         _loc3_[0].attributes.id = 0;
      }
      if(_loc3_[0].attributes.url != null)
      {
         delete _loc3_[0].attributes.url;
      }
      _loc2_ = 0;
      var _loc6_;
      while(_loc2_ < _loc3_.length)
      {
         _loc6_ = _loc3_[_loc2_].attributes.id;
         this.floorXml_arr[_loc6_] = _loc3_[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
      var _loc5_;
      if(this.floorXml_arr.length < 1)
      {
         _loc2_ = 0;
         while(_loc2_ < this.floor_arr.length)
         {
            _loc5_ = this.User.addNewNode(__xml,"floor");
            _loc5_.attributes.id = _loc2_;
            _loc5_.attributes.fill = "";
            _loc2_ = _loc2_ + 1;
         }
      }
      this.fillLayout();
   }
   function createGarageLayout(Void)
   {
      if(this.owner.isGarage() == null || !this.owner.isGarage() || this.door4_mc == null)
      {
         this.door4_mc._visible = false;
         return undefined;
      }
      var _loc2_ = 0;
      while(_loc2_ < 7)
      {
         this.garage_arr.push(this["g_" + _loc2_.toString() + "_mc"]);
         _loc2_ = _loc2_ + 1;
      }
      var _loc3_ = this.garage_arr.length;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.garage_arr[_loc2_].gotoAndStop("garage");
         _loc2_ = _loc2_ + 1;
      }
      this.door4_mc._visible = true;
      this.loadBg_mc._visible = false;
   }
   function fillLayout(Void)
   {
      this.fillTrim(this.getFill(this.trim_xml.attributes.fill));
      var _loc2_ = 0;
      while(_loc2_ < this.wallXml_arr.length)
      {
         this.fillWall(this.getFill(this.wallXml_arr[_loc2_].attributes.fill),_loc2_,true);
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.floorXml_arr.length)
      {
         _loc3_ = !(this.floorXml_arr[_loc2_].attributes.type.toString() == "true" || this.floorXml_arr[_loc2_].attributes.type.toString() == "1") ? false : true;
         this.fillFloor(this.getFill(this.floorXml_arr[_loc2_].attributes.fill),this.floorXml_arr[_loc2_].attributes.id,_loc3_,true);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getFill(__fill)
   {
      var _loc2_ = __fill.split(".")[0];
      if(_loc2_.substr(0,2) == "0x")
      {
         return {fill:_loc2_};
      }
      return this.root.DataMng.getItemData(_loc2_);
   }
   function checkHitTest(__x, __y)
   {
      this.hitObj = null;
      if(this.hitTrim_mc.hitTest(__x,__y,true))
      {
         this.hitObj = new Object({loc:"trim",fun:"fillTrim"});
         return this;
      }
      var _loc8_ = this.hitWall_arr.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc8_)
      {
         if(this.hitWall_arr[_loc2_].hitTest(__x,__y,true))
         {
            this.hitObj = new Object({loc:"wall",fun:"fillWall",id:_loc2_});
            return this;
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc8_ = this.hitFloor_arr.length;
      _loc2_ = 0;
      while(_loc2_ < _loc8_)
      {
         if(this.hitFloor_arr[_loc2_].hitTest(__x,__y,true))
         {
            this.hitObj = new Object({loc:"floor",fun:"fillFloor",id:_loc2_});
            return this;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function isMcHitWall(__mc)
   {
      var _loc10_ = __mc.container_mc.hit_mc.getBounds(__mc.owner);
      var _loc9_ = this.hitWall_arr.length;
      var _loc5_ = 0;
      var _loc4_;
      var _loc3_;
      var _loc2_;
      while(_loc5_ < _loc9_)
      {
         _loc4_ = 0;
         while(_loc4_ < 10)
         {
            _loc3_ = __mc.container_mc["hit_" + _loc4_.toString() + "_mc"];
            if(_loc3_ == null)
            {
               break;
            }
            _loc2_ = {x:_loc3_._x,y:_loc3_._y};
            __mc.container_mc.localToGlobal(_loc2_);
            if(this.hitWall_arr[_loc5_].hitTest(_loc2_.x,_loc2_.y,true) || this.hitTrim_mc.hitTest(_loc2_.x,_loc2_.y,true))
            {
               return true;
            }
            _loc4_ = _loc4_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
      return false;
   }
   function fillWall(__obj, __id, __all)
   {
      if(__all == null)
      {
         if(this.checkException(__obj.sid))
         {
            return undefined;
         }
      }
      var _loc6_ = this.wall_arr[__id];
      var _loc7_ = _loc6_.length;
      var _loc5_ = 0;
      var _loc2_;
      while(_loc5_ < _loc7_)
      {
         _loc2_ = _loc6_[_loc5_];
         if(__obj.fill.substr(0,2) == "0x")
         {
            if(_loc2_.t == "w")
            {
               this.fillColorWall(_loc2_,__obj.fill);
            }
            if(_loc2_.t == "c")
            {
               this.fillColorCorner(_loc2_,__obj.fill);
            }
            if(_loc2_.t == "d")
            {
               this.fillColorDoor(_loc2_,__obj.fill);
            }
            this.wallXml_arr[__id].attributes.fill = __obj.fill != null ? __obj.fill : "";
         }
         else
         {
            if(_loc2_.t == "w")
            {
               this.fillPaternWall(_loc2_,__obj.sid,__id);
            }
            if(_loc2_.t == "c")
            {
               this.fillPaternCorner(_loc2_,__obj.sid,__id);
            }
            if(_loc2_.t == "d")
            {
               this.fillPaternDoor(_loc2_,__obj.sid,__id);
            }
            this.wallXml_arr[__id].attributes.fill = __obj.sid != null ? __obj.sid : "";
         }
         _loc5_ = _loc5_ + 1;
      }
   }
   function fillTrim(__obj)
   {
      if(__obj.fill.substr(0,2) == "0x")
      {
         this.fillColorTRIM(this.trim_mc,__obj.fill);
         this.trim_xml.attributes.fill = __obj.fill != null ? __obj.fill : "";
      }
   }
   function fillFloor(__obj, __id, __type, __all)
   {
      if(__all == null)
      {
         if(this.checkException(__obj.sid))
         {
            return undefined;
         }
      }
      var _loc2_ = this["floor" + (__id != 0 ? __id.toString() : "") + "_mc"];
      if(__obj.fill.substr(0,2) == "0x")
      {
         this.fillColorFloor(_loc2_,__obj.fill,__id);
      }
      else
      {
         this.fillPaternFloor(_loc2_,__obj.sid,__type,__id);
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
      var _loc4_ = _loc3_[0] + __mc.c;
      this.fillBm(__mc,_loc4_,__mc.w,350);
   }
   function fillColorFloor(__mc, __color, __id)
   {
      this.fillColor(__mc,__color,800,600);
      this.saveFloorXML(__id,__color);
   }
   function fillPaternFloor(__mc, __url, __type, __id)
   {
      if(__mc.noPatern_bln)
      {
         return undefined;
      }
      var _loc2_ = new flash.geom.Matrix();
      if(!__type)
      {
         _loc2_.rotate(0.7853981633974483);
         _loc2_.scale(1.5,0.75);
      }
      this.fillBm(__mc,__url,800,600,null,_loc2_);
      this.saveFloorXML(__id,__url,__type);
   }
   function saveFloorXML(__id, __fill, __type)
   {
      this.floorXml_arr[__id].attributes.fill = __fill != null ? __fill : "";
      this.floorXml_arr[__id].attributes.type = !(__type == null || __type == false) ? "1" : "0";
   }
   function fillColorTRIM(__mc, __color)
   {
      this.fillColor(__mc,__color,800,400);
      return undefined;
   }
   function fillBm(__mc, __url, __width, __height, __b, __matrix)
   {
      __mc.bmp_fill_mc.removeMovieClip();
      if(__url == "" || __url == null || isNaN(parseInt(__url)))
      {
         return undefined;
      }
      var _loc4_;
      if(__matrix == null)
      {
         _loc4_ = new flash.geom.Matrix();
         _loc4_.b -= __b != null ? __b : 0;
      }
      else
      {
         _loc4_ = __matrix;
      }
      var _loc5_ = utils.storages.CStaticStorage.getData("PATH_ITEMS") + parseInt(__url) + ".swf";
      var _loc9_ = __url;
      var _loc3_ = __url.split(".");
      if(_loc3_.length > 1)
      {
         _loc9_ = _loc3_[0];
      }
      __mc.init_obj = {fill_str:_loc9_,width_num:__width,height_num:__height,matrix_obj:_loc4_,ovner_mc:__mc};
      __mc.createEmptyMovieClip("bmp_fill_mc",__mc.getNextHighestDepth()).loadMovie(_loc5_);
      __mc._visible = false;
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
   function checkException(__fill)
   {
      var _loc3_ = this.wallXml_arr[0].attributes.fill;
      if(this.checkExceptionByFill(_loc3_))
      {
         if(parseInt(_loc3_) != parseInt(__fill))
         {
            this.fillAll("");
            if(this.checkExceptionByFill(__fill))
            {
               this.fillAll(__fill);
               return true;
            }
            return false;
         }
         return true;
      }
      if(this.checkExceptionByFill(__fill))
      {
         this.fillAll(__fill);
         return true;
      }
   }
   function checkExceptionByFill(__fill)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.ex_arr.length)
      {
         if(this.ex_arr[_loc2_] == parseInt(__fill))
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function fillAll(__fill)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.wallXml_arr.length)
      {
         this.wallXml_arr[_loc2_].attributes.fill = __fill != null ? __fill : "";
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 0;
      while(_loc2_ < this.floorXml_arr.length)
      {
         this.floorXml_arr[_loc2_].attributes.fill = __fill != null ? __fill : "";
         _loc2_ = _loc2_ + 1;
      }
      this.fillLayout();
   }
}
