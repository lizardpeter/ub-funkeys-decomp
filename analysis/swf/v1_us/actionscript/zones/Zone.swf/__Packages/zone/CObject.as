class zone.CObject extends MovieClip
{
   var busy;
   var container_mc;
   var isVisible;
   var nH;
   var nLoadDelay;
   var nW;
   var onEnterFrame;
   var owner;
   var path_mc;
   var watch;
   var x;
   var xmlAccess;
   var xmlData;
   var y;
   var type = "";
   var name = "";
   var url = "";
   var ext = "";
   var offsetx = 0;
   var offsety = 0;
   var kind = "";
   var enabled = "0";
   var access_array = new Array();
   var PATH_ZONE = "";
   function CObject()
   {
      super();
      this.owner = this._parent;
      this.PATH_ZONE = utils.storages.CStaticStorage.getData("PATH_ZONE","").toString();
   }
   function init(__delay)
   {
      if(this.xmlData == undefined)
      {
         return undefined;
      }
      this.nLoadDelay = __delay;
      this.nW = this._parent.grid_mc.nodeWidth;
      this.nH = this._parent.grid_mc.nodeHeight;
      this.isVisible = false;
      this.watch("isVisible",this.onVisibleChanged,this);
      for(var _loc4_ in this.xmlData.attributes)
      {
         this[_loc4_] = this.xmlData.attributes[_loc4_];
      }
      this.offsetx = Number(this.offsetx);
      this.offsety = Number(this.offsety);
      this.x = Number(this.x);
      this.y = Number(this.y);
      if(this.busy != undefined)
      {
         this.parseBusy(this.busy);
      }
      var _loc3_ = 0;
      while(_loc3_ < this.xmlData.childNodes.length)
      {
         if(this.xmlData.childNodes[_loc3_].nodeName == "access")
         {
            this.setAccess(this.xmlData.childNodes[_loc3_]);
         }
         _loc3_ = _loc3_ + 1;
      }
      if(this.container_mc == undefined)
      {
         this.createEmptyMovieClip("container_mc",100);
      }
      this.container_mc._x = this.offsetx;
      this.container_mc._y = this.offsety;
      this.ext = this.url.substr(this.url.length - 3).toLowerCase();
      if(this.nLoadDelay != null && this.nLoadDelay > 0)
      {
         _global.setTimeout(this.container_mc,"loadMovie",this.nLoadDelay,this.PATH_ZONE + this.url);
      }
      else
      {
         this.container_mc.loadMovie(this.PATH_ZONE + this.url);
      }
      var _loc5_ = {x:this.x,y:this.y};
      this.owner.localToGlobal(_loc5_);
      var _loc6_ = this.owner.grid_mc.getNodeAtCrd(_loc5_);
      if(_loc6_ != null)
      {
         this.owner.grid_mc.moveToNode(this,_loc6_,true);
      }
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == true)
      {
         this.onEnterFrame = function()
         {
            if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
            {
               this.owner.onObjectLoad();
               this.onObjectLoad();
               delete this.onEnterFrame;
            }
         };
      }
   }
   function onVisibleChanged(prop, oldVal, newVal, owner)
   {
      if(oldVal != newVal)
      {
         if(newVal == true)
         {
            owner.container_mc.playIt();
         }
         else
         {
            owner.container_mc.stopIt();
         }
      }
      return newVal;
   }
   function onObjectLoad(Void)
   {
      if(this.offsetx == 0 && this.offsety == 0)
      {
         this.container_mc._x -= this.container_mc._width / 2;
         this.container_mc._y -= this.container_mc._height / 2;
      }
      if(Boolean(utils.storages.CStaticStorage.getData("ZONE_EDITOR")) == true)
      {
         this.fillNodeBusy();
      }
   }
   function initEditor(Void)
   {
      if(this.xmlData == undefined)
      {
         return undefined;
      }
      for(var _loc2_ in this.xmlData.attributes)
      {
         this[_loc2_] = this.xmlData.attributes[_loc2_];
      }
      if(this.busy != undefined)
      {
         this.parseBusy(this.busy);
      }
      if(this.container_mc == undefined)
      {
         this.createEmptyMovieClip("container_mc",100);
      }
      this.container_mc.loadMovie(utils.storages.CStaticStorage.getData("PATH_ZONE").toString() + this.url);
      this.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
         {
            this.owner.onObjectLoad();
            this.onObjectLoad();
            delete this.onEnterFrame;
         }
      };
   }
   function getXMLData(Void)
   {
      return this.xmlData;
   }
   function setAccess(__data)
   {
      if(__data == null)
      {
         return undefined;
      }
      this.xmlAccess = __data;
      this.access_array = new Array();
      var _loc3_ = this.xmlAccess.childNodes.length;
      if(_loc3_ == 0 || _loc3_ == 1 && this.access_array[0] == "*")
      {
         this.access_array = this.owner.getAccess().slice();
         this.xmlAccess = this.owner.getAccessXML();
         _loc3_ = this.xmlAccess.childNodes.length;
      }
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.access_array.push(__data.childNodes[_loc2_].attributes.type);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getAccess(Void)
   {
      return this.xmlAccess;
   }
   function checkAccess(__id)
   {
      if(__id == undefined || __id == "")
      {
         return false;
      }
      var _loc3_ = this.access_array.length;
      if(_loc3_ == 0)
      {
         return true;
      }
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.access_array[_loc2_] == __id)
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function parseBusy(__busy)
   {
      var _loc8_ = __busy;
      this.busy = new Array();
      var _loc4_;
      var _loc7_;
      var _loc2_;
      var _loc3_;
      if(_loc8_ != undefined && _loc8_ != "")
      {
         _loc4_ = _loc8_.split(",");
         _loc7_ = _loc4_.length;
         _loc2_ = 0;
         while(_loc2_ < _loc7_)
         {
            if(_loc4_[_loc2_] != undefined && _loc4_[_loc2_] != "")
            {
               _loc3_ = _loc4_[_loc2_].split(":");
               this.busy.push({x:parseInt(_loc3_[0]),y:parseInt(_loc3_[1])});
            }
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function accommObject(Void)
   {
      this.container_mc._x = this.offsetx;
      this.container_mc._y = this.offsety;
      var _loc2_ = {x:this._x,y:this._y};
      this.owner.localToGlobal(_loc2_);
      var _loc3_ = this.owner.grid_mc.getNodeAtCrd(_loc2_);
      this.owner.grid_mc.moveToNode(this,_loc3_,true);
      this.x = this._x;
      this.y = this._y;
      this.owner.xo_txt.text = this._x.toString();
      this.owner.yo_txt.text = this._y.toString();
   }
   function accommObjectEdit(Void)
   {
      this.container_mc._x = this.offsetx;
      this.container_mc._y = this.offsety;
   }
   function accommObjectR(Void)
   {
      this.container_mc._x = this.offsetx;
      this.container_mc._y = this.offsety;
      var _loc2_ = {x:this.x + this.owner.grid_mc._x,y:this.y + this.owner.grid_mc._y};
      var _loc3_ = this.owner.grid_mc.getNodeAtCrd(_loc2_);
      this.owner.grid_mc.moveToNode(this,_loc3_,true);
   }
   function fillNodeBusy(Void)
   {
      this.path_mc.removeMovieClip();
      this.path_mc = this.createEmptyMovieClip("path_mc",50);
      var _loc4_ = {x:0,y:0};
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < this.busy.length)
      {
         if(this.busy[_loc2_].x == 0 && this.busy[_loc2_].y == 0)
         {
            _loc3_ = 0;
         }
         else
         {
            _loc3_ = 65280;
         }
         this.moveToNode(this.busy[_loc2_],_loc4_,_loc3_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function moveToNode(__busy, __node, __color)
   {
      var _loc2_ = {x:__node.x + __busy.x,y:__node.y + __busy.y};
      this.fillNode(_loc2_,__color);
   }
   function fillNode(__n, __c)
   {
      var crd = this.getCrdForNode(__n);
      var nW = this.nW;
      var nH = this.nH;
      with(this.path_mc)
      {
         lineStyle(0,__c,100);
         beginFill(__c,100);
         moveTo(crd.x - nW / 2,crd.y);
         lineTo(crd.x,crd.y - nH / 2);
         lineTo(crd.x + nW / 2,crd.y);
         lineTo(crd.x,crd.y + nH / 2);
         lineTo(crd.x - nW / 2,crd.y);
         endFill();
      }
   }
   function getCrdForNode(__n)
   {
      var _loc2_ = new Object({x:0,y:0});
      _loc2_.x = (__n.x - __n.y) * Number(this.nW) / 2;
      _loc2_.y = (__n.x + __n.y) * Number(this.nH) / 2;
      return _loc2_;
   }
}
