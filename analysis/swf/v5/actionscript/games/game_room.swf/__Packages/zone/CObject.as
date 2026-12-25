class zone.CObject extends MovieClip
{
   var PATH_ZONE;
   var access_array;
   var busy;
   var container_mc;
   var ext;
   var height;
   var kind;
   var kind_1;
   var nH;
   var nLoadDelay;
   var nW;
   var name;
   var node;
   var offsetx;
   var offsety;
   var onEnterFrame;
   var owner;
   var path_mc;
   var type;
   var url;
   var watch;
   var width;
   var x;
   var xmlAccess;
   var xmlData;
   var y;
   var isVisible = false;
   var isActive = false;
   function CObject()
   {
      super();
      this.owner = this._parent;
      this.isVisible = false;
      this.isActive = false;
      this.type = "";
      this.name = "";
      this.url = "";
      this.ext = "";
      this.offsetx = 0;
      this.offsety = 0;
      this.width = 1;
      this.height = 1;
      this.kind = "";
      this.kind_1 = "";
      this.enabled = "0";
      this.PATH_ZONE = String(utils.storages.CStaticStorage.getData("PATH_ZONE",""));
   }
   function init(__delay)
   {
      if(this.xmlData == null)
      {
         return undefined;
      }
      this.nLoadDelay = __delay;
      this.nW = this._parent.grid_mc.nodeWidth;
      this.nH = this._parent.grid_mc.nodeHeight;
      this.watch("isVisible",this.onVisibleChanged,this);
      this.watch("isActive",this.onActiveChanged,this);
      for(var _loc3_ in this.xmlData.attributes)
      {
         this[_loc3_] = this.xmlData.attributes[_loc3_];
      }
      this.offsetx = Number(this.offsetx);
      this.offsety = Number(this.offsety);
      this.x = Number(this.x);
      this.y = Number(this.y);
      if(this.busy != null)
      {
         this.parseBusy(this.busy);
      }
      this.ext = this.url.substr(this.url.length - 3).toLowerCase();
      this.isActive = this.ext != null && this.ext == "swf";
      if(this.container_mc)
      {
         this.container_mc.removeMovieClip();
      }
      this.initContainer();
      this.access_array = new Array();
      if(this.isActive)
      {
         this.setAccess(utils.xml.CXMLUtils.findChildByName(this.xmlData,"access",true));
      }
      if(this.nLoadDelay != null && this.nLoadDelay > 0)
      {
         _global.setTimeout(this,"loadImage",this.nLoadDelay);
      }
      else
      {
         this.loadImage();
      }
      var _loc4_;
      if(this.node == null && !Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         _loc4_ = {x:this.x,y:this.y};
         this.owner.localToGlobal(_loc4_);
         this.node = this.owner.grid_mc.getNodeAtCrd(_loc4_);
      }
      if(this.node != null)
      {
         this.owner.grid_mc.moveToNode(this,this.node,true);
      }
   }
   function loadImage(Void)
   {
      this.container_mc.clear();
      this.container_mc._visible = true;
      this.container_mc.loadMovie(this.PATH_ZONE + this.url);
   }
   function unloadImage(Void)
   {
      this.container_mc.removeMovieClip();
      this.initContainer();
   }
   function initContainer(Void)
   {
      this.createEmptyMovieClip("container_mc",100);
      this.container_mc._x = this.offsetx;
      this.container_mc._y = this.offsety;
      this.container_mc._visible = false;
      this.container_mc.lineStyle(1,16777215,100);
      this.container_mc.beginFill(16777215);
      this.container_mc.lineTo(this.width,0);
      this.container_mc.lineTo(this.width,this.height);
      this.container_mc.lineTo(0,this.height);
      this.container_mc.lineTo(0,0);
      this.container_mc.endFill();
   }
   function initHint(__txt)
   {
      if(__txt != null)
      {
         this.container_mc._btn.addHint(__txt);
      }
   }
   function initOnRelease(__owner, __method)
   {
      if(__owner != null && __method != null)
      {
         this.container_mc._btn.onRelease = utils.delegate.DelegateX.create(__owner,__method,this);
      }
   }
   function onObjectLoad(Void)
   {
      CLogger.trace("CObject::onObjectLoad: " + this.url);
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == true)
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
         if(this.width == 1 && this.height == 1)
         {
            this.width = this.container_mc._width;
            this.height = this.container_mc._height;
            this.xmlData.attributes.width = this.width;
            this.xmlData.attributes.height = this.height;
         }
         this.container_mc.stopIt();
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
   function onActiveChanged(prop, oldVal, newVal, owner)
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
      var _loc4_ = this.xmlAccess.childNodes.length;
      var _loc2_;
      var _loc3_;
      if(!(_loc4_ == 0 || _loc4_ == 1 && this.access_array[0] == "*"))
      {
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            _loc3_ = this.xmlAccess.childNodes[_loc2_].attributes.type == null ? this.xmlAccess.childNodes[_loc2_].attributes.id : this.xmlAccess.childNodes[_loc2_].attributes.type;
            this.access_array.push(_loc3_);
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function getAccess(Void)
   {
      return this.xmlAccess;
   }
   function checkAccess(__id)
   {
      if(__id == null || __id == "")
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
   function getRandomID(Void)
   {
      CLogger.trace("CObject::getRandomID: " + this);
      return this.access_array[Math.floor(Math.random() * this.access_array.length)];
   }
   function getRandomID_NE(Void)
   {
      var _loc8_;
      var _loc5_ = this.access_array.slice();
      var _loc7_ = _loc5_.length;
      var _loc3_ = 0;
      var _loc4_;
      var _loc2_;
      var _loc6_;
      while(_loc3_ < _loc7_)
      {
         _loc4_ = Math.floor(Math.random() * _loc5_.length);
         _loc2_ = _loc5_[_loc4_];
         _loc6_ = this.owner._DataMng.getFunkeyData(_loc2_);
         if(_loc6_.special == "0")
         {
            _loc8_ = _loc2_;
            break;
         }
         _loc5_.splice(_loc4_,1);
         _loc3_ = _loc3_ + 1;
      }
      return _loc8_;
   }
   function parseBusy(__busy)
   {
      var _loc8_ = __busy;
      this.busy = new Array();
      var _loc4_;
      var _loc7_;
      var _loc2_;
      var _loc3_;
      if(_loc8_ != null && _loc8_ != "")
      {
         _loc4_ = _loc8_.split(",");
         _loc7_ = _loc4_.length;
         _loc2_ = 0;
         while(_loc2_ < _loc7_)
         {
            if(_loc4_[_loc2_] != null && _loc4_[_loc2_] != "")
            {
               _loc3_ = _loc4_[_loc2_].split(":");
               this.busy.push({x:parseInt(_loc3_[0]),y:parseInt(_loc3_[1])});
            }
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function initEditor(Void)
   {
      if(this.xmlData == null)
      {
         return undefined;
      }
      for(var _loc2_ in this.xmlData.attributes)
      {
         this[_loc2_] = this.xmlData.attributes[_loc2_];
      }
      if(this.busy != null)
      {
         this.parseBusy(this.busy);
      }
      if(this.container_mc == null)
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
   function accommObject(Void)
   {
      this.container_mc._x = this.offsetx;
      this.container_mc._y = this.offsety;
      var _loc2_ = {x:this._x,y:this._y};
      this.owner.localToGlobal(_loc2_);
      this.node = this.owner.grid_mc.getNodeAtCrd(_loc2_);
      this.owner.grid_mc.moveToNode(this,this.node,true);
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
      this.node = this.owner.grid_mc.getNodeAtCrd(_loc2_);
      this.owner.grid_mc.moveToNode(this,this.node,true);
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
         _loc3_ = !(this.busy[_loc2_].x == 0 && this.busy[_loc2_].y == 0) ? 65280 : 0;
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
