class crib.layouts.CLayout extends MovieClip
{
   var DataMng;
   var User;
   var data_xml;
   var door4_mc;
   var fillAll_bln;
   var floorXml_arr;
   var floor_arr;
   var floor_mc;
   var garage_arr;
   var hitFloor_arr;
   var hitFloor_mc;
   var hitObj;
   var hitTrim_mc;
   var hitWallR_arr;
   var hitWall_arr;
   var message_cls;
   var onEnterFrame;
   var owner_mc;
   var popup_cls;
   var profile_xml;
   var root_mc;
   var screen_xml;
   var toolBar_mc;
   var trim_mc;
   var trim_xml;
   var user_cls;
   var wallXml_arr;
   var wall_arr;
   function CLayout(Void)
   {
      super();
      this._visible = false;
      this.root_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.User = this.root_mc.User;
      this.DataMng = this.root_mc.DataMng;
      this.user_cls = this.root_mc.User;
      this.owner_mc = crib.CCribRoom(this._parent._parent);
      this.message_cls = this.root_mc.MsgMng;
      this.toolBar_mc = this.owner_mc.toolBar_mc;
      this.popup_cls = this.root_mc.popupMng_mc;
      this.fillAll_bln = false;
      this._visible = false;
      this.onEnterFrame = function()
      {
         if(this.getBytesTotal() == this.getBytesLoaded() && this._width > 0)
         {
            _global.setTimeout(this,"init",100);
            this.onEnterFrame = null;
         }
      };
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
      this.floor_arr = new Array(this.floor_mc);
      this.hitFloor_arr = new Array(this.hitFloor_mc);
      _loc2_ = 1;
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
   function clearLayout(Void)
   {
      this.trim_mc[i].removeMovieClip();
      this.trim_mc[i] = null;
      var i = 0;
      var _loc2_;
      while(i < this.wall_arr.length)
      {
         _loc2_ = 0;
         while(_loc2_ < this.wall_arr[i].length)
         {
            this.wall_arr[i][_loc2_].removeMovieClip();
            this.wall_arr[i][_loc2_] = null;
            _loc2_ = _loc2_ + 1;
         }
         this.hitWall_arr[i].removeMovieClip();
         this.hitWall_arr[i] = null;
         this.hitWallR_arr[i].removeMovieClip();
         this.hitWallR_arr[i] = null;
         i++;
      }
      this.hitFloor_mc.removeMovieClip();
      this.hitFloor_mc = null;
      var i = 0;
      while(i < this.floor_arr.length)
      {
         this.floor_arr[i].removeMovieClip();
         this.floor_arr[i] = null;
         this.hitFloor_arr[i].removeMovieClip();
         this.hitFloor_arr[i] = null;
         i++;
      }
      this.root_mc = null;
      this.User = null;
      this.DataMng = null;
      this.user_cls = null;
      this.owner_mc = null;
      this.message_cls = null;
      this.toolBar_mc = null;
      this.popup_cls = null;
      this = null;
      this.removeMovieClip();
   }
   function onAllLoad(Void)
   {
      CLogger.trace("onAllLoad:: this = " + this);
      CLogger.trace("onAllLoad:: this.owner_mc.sType = " + this.owner_mc.sType);
      if(this.owner_mc.sType == "crib")
      {
         this.createGarageLayout();
      }
      this._visible = this.owner_mc != null;
      CLogger.trace("onAllLoad:: this.owner_mc = " + this.owner_mc);
      this.owner_mc.onLayoutLoad(this);
   }
   function parseXML(__xmlScreen, __xmlProf)
   {
      this.screen_xml = __xmlScreen;
      this.profile_xml = __xmlProf;
      if(this.owner_mc.sType != "crib")
      {
         this.createGarageLayout();
      }
      this.data_xml = utils.xml.CXMLUtils.findChildByName(this.screen_xml,"layout",true);
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"walls",true);
      if(_loc7_ == null && this.owner_mc.sType == "crib" && this.owner_mc.isDecor_bln)
      {
         _loc7_ = this.User.addNewNode(this.data_xml,"walls");
      }
      this.wallXml_arr = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"wall",true);
      var _loc2_;
      var _loc4_;
      if(this.wallXml_arr.length < 1 && this.owner_mc.sType == "crib" && this.owner_mc.isDecor_bln)
      {
         _loc2_ = 0;
         while(_loc2_ < this.wall_arr.length)
         {
            _loc4_ = this.User.addNewNode(_loc7_,"wall");
            _loc4_.attributes.id = _loc2_;
            _loc4_.attributes.fill = "";
            _loc2_ = _loc2_ + 1;
         }
      }
      this.trim_xml = utils.xml.CXMLUtils.findChildByName(this.data_xml,"trim",true);
      if(this.trim_xml == null && this.owner_mc.sType == "crib" && this.owner_mc.isDecor_bln)
      {
         this.trim_xml = this.User.addNewNode(this.data_xml,"trim");
         this.trim_xml.attributes.fill = "";
      }
      this.floorXml_arr = new Array();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(this.data_xml,"floor",true);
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
      if(this.floorXml_arr.length < 1 && this.owner_mc.sType == "crib" && this.owner_mc.isDecor_bln)
      {
         _loc2_ = 0;
         while(_loc2_ < this.floor_arr.length)
         {
            _loc5_ = this.User.addNewNode(this.data_xml,"floor");
            _loc5_.attributes.id = _loc2_;
            _loc5_.attributes.fill = "";
            _loc2_ = _loc2_ + 1;
         }
      }
      this.fillLayout();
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
      return this.DataMng.getItemData(_loc2_);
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
               this.fillPaternWall(_loc2_,__obj,__id);
            }
            if(_loc2_.t == "c")
            {
               this.fillPaternCorner(_loc2_,__obj,__id);
            }
            if(_loc2_.t == "d")
            {
               this.fillPaternDoor(_loc2_,__obj,__id);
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
         this.fillColor(this.trim_mc,__obj.fill,800,400);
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
         this.fillPaternFloor(_loc2_,__obj,__type,__id);
      }
   }
   function fillColorWall(__mc, __color)
   {
      this.fillColor(__mc,__color,__mc.w,350);
   }
   function fillPaternWall(__mc, __obj, __id)
   {
      var _loc2_ = __id % 2 != 0 ? -0.5 : 0.5;
      this.fillBm(__mc,__obj,__mc.w,350,_loc2_);
   }
   function fillColorDoor(__mc, __color)
   {
      this.fillColor(__mc,__color,__mc.w,100);
   }
   function fillPaternDoor(__mc, __obj)
   {
      this.fillBm(__mc,__obj,__mc.w,100);
   }
   function fillColorCorner(__mc, __color)
   {
      this.fillColor(__mc,__color,__mc.w,350);
   }
   function fillPaternCorner(__mc, __obj)
   {
      this.fillBm(__mc,__obj,__mc.w,350);
   }
   function fillColorFloor(__mc, __color, __id)
   {
      this.fillColor(__mc,__color,800,600);
      this.saveFloorXML(__id,__color);
   }
   function fillPaternFloor(__mc, __obj, __type, __id)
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
      this.fillBm(__mc,__obj,800,600,null,_loc2_);
      this.saveFloorXML(__id,__obj.sid,__type);
   }
   function saveFloorXML(__id, __fill, __type)
   {
      this.floorXml_arr[__id].attributes.fill = __fill != null ? __fill : "";
      this.floorXml_arr[__id].attributes.type = !(__type == null || __type == false) ? "1" : "0";
   }
   function fillBm(__mc, __obj, __width, __height, __b, __matrix)
   {
      __mc.bmp_fill_mc.removeMovieClip();
      if(__obj == null)
      {
         return undefined;
      }
      var _loc2_;
      if(__matrix == null)
      {
         _loc2_ = new flash.geom.Matrix();
         _loc2_.b -= __b != null ? __b : 0;
      }
      else
      {
         _loc2_ = __matrix;
      }
      var _loc3_ = utils.storages.CStaticStorage.getData("PATH_ITEMS") + String(__obj.fill);
      __mc.init_obj = {fill_str:__obj.sid,width_num:__width,height_num:__height,matrix_obj:_loc2_,ovner_mc:__mc};
      __mc.createEmptyMovieClip("bmp_fill_mc",__mc.getNextHighestDepth()).loadMovie(_loc3_);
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
      var _loc5_ = this.wallXml_arr[0].attributes.fill;
      var _loc3_ = this.DataMng.getItemData(_loc5_);
      var _loc2_ = this.DataMng.getItemData(__fill);
      if(_loc3_.isFillAll == 1 && _loc3_.isFillAll != null)
      {
         if(parseInt(_loc5_) != parseInt(__fill))
         {
            this.fillAll("");
            if(_loc2_.isFillAll == 1 && _loc2_.isFillAll != null)
            {
               this.fillAll(__fill);
               return true;
            }
            return false;
         }
         return true;
      }
      if(_loc2_.isFillAll == 1 && _loc2_.isFillAll != null)
      {
         this.fillAll(__fill);
         return true;
      }
      return false;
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
   function createGarageLayout(Void)
   {
      if(!this.isGarage() || this.owner_mc.room_screen_id != "l")
      {
         this.door4_mc._visible = false;
         return undefined;
      }
      this.garage_arr = new Array();
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < 10)
      {
         _loc2_ = this["g_" + _loc3_.toString() + "_mc"];
         if(_loc2_ != null)
         {
            this.garage_arr.push(_loc2_);
            _loc2_.gotoAndStop("garage");
         }
         _loc3_ = _loc3_ + 1;
      }
      this.door4_mc._visible = true;
   }
   function isGarage(Void)
   {
      if(this.owner_mc.sType == "crib_v")
      {
         return this.checkGarageLayout();
      }
      if(this.owner_mc.sType == "crib_chat")
      {
         if(this.profile_xml.attributes.car.toString() == "1")
         {
            return this.checkGarageLayout();
         }
         return false;
      }
      return this.user_cls.hasCar();
   }
   function checkGarageLayout(Void)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.profile_xml,"bitty-crib",true);
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc5_,"screens",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"screen",true);
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc4_.length)
      {
         _loc2_ = _loc4_[_loc3_];
         if((_loc2_.attributes.rid == "g" || _loc2_.attributes.id == 3 || _loc2_.attributes.name == "Garage") && _loc2_.firstChild != null && _loc2_.firstChild.attributes.id != null)
         {
            return true;
         }
         _loc3_ = _loc3_ + 1;
      }
      return false;
   }
}
