class CChatBubble
{
   var __crd;
   var __funkey;
   var __holder;
   var __owner;
   var __scale;
   var __static;
   var border_mc;
   var c_h;
   var c_w;
   var owner;
   var shiftY;
   var timeout;
   static var fill = 16777215;
   static var lineColor = 0;
   static var stageWidth = 800;
   static var stageHeight = 600;
   static var maxWidth = 275;
   static var r = 20;
   static var d = 40;
   var defTime = 3000;
   function CChatBubble(text, funkey, crd)
   {
      if(text == null || text == "" || funkey == null)
      {
         return;
      }
      this.__owner = funkey.owner;
      this.__funkey = funkey;
      this.__crd = crd != null ? crd : {x:this.__funkey._x,y:this.__funkey._y};
      this.__static = crd != null;
      this.__scale = 100;
      this.shiftY = -50;
      init();
      _global.clearTimeout(this.timeout);
      this.draw(text.toUpperCase());
      this.timeout = _global.setTimeout(this,"close",this.defTime);
   }
   static function init()
   {
   }
   function draw(text)
   {
      CLogger.trace("CChatBubble::draw: " + text);
      var _loc12_;
      if(this.__funkey.bubble_mc == null)
      {
         _loc12_ = this.__owner.getNextHighestDepth();
         _loc12_ = _loc12_ > 0 ? _loc12_ : 1;
         this.__holder = this.__owner.createEmptyMovieClip("bubble" + _loc12_ + "_mc",_loc12_);
         this.__funkey.bubble_mc = this.__holder;
      }
      else
      {
         this.__holder = this.__funkey.bubble_mc;
      }
      this.__holder._xscale = this.__holder._yscale = this.__scale;
      var _loc11_ = this.__holder;
      _loc11_._visible = false;
      _loc11_.owner = this;
      _loc11_.onEnterFrame = function()
      {
         this.owner.drawBorder();
      };
      var _loc8_ = _loc11_.createEmptyMovieClip("_mc",100);
      _loc8_.createTextField("_txt",100,0,0,maxWidth,20);
      var _loc6_ = _loc11_._mc._txt;
      var _loc5_ = text.toLowerCase().split("#");
      var _loc10_;
      var _loc2_;
      var _loc4_;
      var _loc7_;
      var _loc3_;
      if(_loc5_.length > 1)
      {
         _loc10_ = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT")).toolBar_mc.chatMng_mc.categoryS_arr;
         _loc2_ = 0;
         while(_loc2_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc2_];
            if(_loc4_ != null && _loc4_ != "")
            {
               _loc7_ = _loc2_ != 0 ? _loc8_["sm_" + (_loc2_ - 1).toString() + "_mc"]._x + 22 : 0;
               _loc3_ = _loc8_.createEmptyMovieClip("sm_" + _loc2_.toString() + "_mc",_loc2_);
               _loc3_._x = _loc7_;
               _loc3_.createEmptyMovieClip("container_mc",1).loadMovie(String(utils.storages.CStaticStorage.getData("PATH_CRIB")) + _loc10_[_loc5_[_loc2_]].url);
            }
            _loc2_ = _loc2_ + 1;
         }
         this.c_w = (_loc5_.length - 1) * 22;
         this.c_h = 20;
         if(this.c_w < 2 * r)
         {
            this.c_w = 2 * r;
         }
         if(_loc5_.length == 2)
         {
            _loc8_.sm_0_mc._x = this.c_w / 2 - 11;
         }
         return undefined;
      }
      _loc6_.selectable = false;
      _loc6_.border = false;
      _loc6_.multiline = true;
      _loc6_.autoSize = true;
      _loc6_.wordWrap = true;
      _loc6_.text = text;
      var _loc9_ = _loc6_.getTextFormat();
      _loc9_.font = "DefFont_b";
      _loc9_.size = 14;
      _loc6_.setTextFormat(_loc9_);
      _loc6_.setNewTextFormat(_loc9_);
      _loc6_.embedFonts = true;
      if(_loc6_.maxscroll == 1)
      {
         _loc6_.multiline = false;
         _loc6_.wordWrap = false;
         _loc9_.align = "center";
         _loc6_.setTextFormat(_loc9_);
         if(_loc6_._width < 2 * r)
         {
            _loc6_.autoSize = false;
            _loc6_._width = 2 * r;
         }
      }
      this.c_w = _loc6_._width;
      this.c_h = _loc6_._height;
      false;
   }
   function drawBorder()
   {
      CLogger.trace("CChatBubble::drawBorder:");
      var _loc5_ = this.__holder;
      var _loc10_ = _loc5_._txt;
      var _loc11_ = _loc5_._mc;
      var _loc7_ = this.c_w;
      var _loc6_ = this.c_h;
      var _loc3_ = 0;
      var _loc2_ = 0;
      var _loc0_;
      var _loc4_ = this.border_mc = _loc5_.createEmptyMovieClip("border",1);
      _loc4_.beginFill(fill,100);
      _loc4_.lineStyle(2);
      _loc4_.moveTo(_loc3_ + r * 0.5,_loc2_);
      _loc4_.lineTo(_loc3_ + r,_loc2_ - d);
      _loc4_.curveTo(_loc3_,_loc2_ - d,_loc3_,_loc2_ - r - d);
      _loc4_.lineTo(_loc3_,_loc2_ - d - _loc6_);
      _loc4_.curveTo(_loc3_,_loc2_ - d - r - _loc6_,_loc3_ + r,_loc2_ - r - d - _loc6_);
      _loc4_.lineTo(_loc3_ + _loc7_,_loc2_ - r - d - _loc6_);
      _loc4_.curveTo(_loc3_ + _loc7_ + r,_loc2_ - r - d - _loc6_,_loc3_ + _loc7_ + r,_loc2_ - d - _loc6_);
      _loc4_.lineTo(_loc3_ + _loc7_ + r,_loc2_ - r - d);
      _loc4_.curveTo(_loc3_ + _loc7_ + r,_loc2_ - d,_loc3_ + _loc7_,_loc2_ - d);
      _loc4_.lineTo(_loc3_ + r + r,_loc2_ - d);
      _loc4_.lineTo(_loc3_ + r * 0.5,_loc2_);
      _loc4_.endFill();
      this.align();
      var _loc9_ = new flash.filters.DropShadowFilter(5,60,0,1,16,16,0.9,3,false,false,false);
      var _loc8_ = new Array();
      _loc8_.push(_loc9_);
      _loc5_.filters = _loc8_;
      if(!this.__static)
      {
         this.syncr();
         _loc5_.onEnterFrame = function()
         {
            this.owner.syncr();
         };
      }
      else
      {
         delete _loc5_.onEnterFrame;
      }
      _loc5_._visible = true;
   }
   function align()
   {
      var _loc2_ = this.__holder;
      _loc2_._x = this.__crd.x;
      _loc2_._y = this.__crd.y + this.shiftY;
      var _loc3_ = _loc2_.border.getBounds(_loc2_);
      var _loc5_ = {x:_loc3_.xMin,y:_loc3_.yMin};
      _loc2_.localToGlobal(_loc5_);
      var _loc4_ = {x:_loc3_.xMax,y:_loc3_.yMax};
      _loc2_.localToGlobal(_loc4_);
      if(_loc5_.y < 50)
      {
         _loc2_.border._yscale = -100;
         _loc2_._mc._y = d + r * 0.5;
         this.shiftY = -15;
      }
      else
      {
         _loc2_.border._yscale = 100;
         _loc2_._mc._y = - d - r * 0.5 - _loc2_._mc._height;
         this.shiftY = -50;
      }
      _loc2_._y = this.__crd._y + this.shiftY;
      if(_loc4_.x > stageWidth - 2)
      {
         _loc2_.border._xscale = -100;
         _loc2_._mc._x = - _loc3_.xMax + r * 0.5;
      }
      else
      {
         _loc2_.border._xscale = 100;
         _loc2_._mc._x = r * 0.5;
      }
   }
   function syncr()
   {
      this.__crd.x = this.__funkey._x;
      this.__crd.y = this.__funkey._y;
      this.__holder._x = this.__crd.x;
      this.__holder._y = this.__crd.y + this.shiftY;
   }
   function close()
   {
      var _loc2_ = this.__owner.grid_mc.getDepth();
      if(_loc2_ != null)
      {
         this.__holder.swapDepths(_loc2_ - 1);
      }
      this.__funkey.bubble_mc = null;
      this.__holder.removeMovieClip();
   }
}
