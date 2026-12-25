class controls.map.CMap extends MovieClip
{
   var PATH_ZONE;
   var coef;
   var mapHeight;
   var mapImg_mc;
   var mapWidth;
   var marker_mc;
   var onEnterFrame;
   var owner;
   var root;
   var sMap;
   var sZone;
   var shiftX;
   var shiftY;
   var xCnt;
   var xStep;
   var yCnt;
   var yStep;
   function CMap()
   {
      super();
      this.owner = this._parent;
      this.root = this.owner.owner;
   }
   function init(Void)
   {
      CLogger.trace("CMap:init: ");
      this.PATH_ZONE = String(utils.storages.CStaticStorage.getData("PATH_ZONE",""));
      this.sZone = "";
      this.mapWidth = 260;
      this.mapHeight = 190;
      this.xCnt = 5;
      this.yCnt = 5;
      this.coef = 1;
      this.xStep = this.mapWidth / this.xCnt;
      this.yStep = this.mapHeight / this.yCnt;
      this.mapImg_mc._visible = false;
      this.mapImg_mc.loadMovie(this.PATH_ZONE + "Map.swf");
      this.onEnterFrame = function()
      {
         if(this.mapImg_mc.getBytesLoaded() == this.mapImg_mc.getBytesTotal())
         {
            this.mapImg_mc.gotoAndStop(this.sZone);
            this.mapImg_mc._visible = true;
            this.onEnterFrame = null;
         }
      };
   }
   function refreshMap(__map)
   {
      if(__map == null)
      {
         return undefined;
      }
      var _loc5_ = 0;
      var _loc3_;
      var _loc4_;
      var _loc2_;
      while(_loc5_ < this.yCnt)
      {
         _loc3_ = 0;
         while(_loc3_ < this.xCnt)
         {
            _loc4_ = _loc5_ * this.xCnt + _loc3_;
            _loc2_ = this.mapImg_mc.cover_mc["t" + (_loc4_ + 1) + "_mc"];
            if(__map.charAt(_loc4_) == "0")
            {
               _loc2_._visible = true;
               _loc2_._alpha = 100;
            }
            else if(_loc2_._visible == true)
            {
               _loc2_._alpha = 100;
               _loc2_.onEnterFrame = function()
               {
                  this._alpha -= 10;
                  if(this._alpha <= 0)
                  {
                     this._visible = false;
                     this._alpha = 100;
                     this.onEnterFrame = null;
                  }
               };
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
   }
   function setMarker(__x, __y)
   {
      this.marker_mc._x = this.mapImg_mc._x + __x;
      this.marker_mc._y = this.mapImg_mc._y + __y;
   }
   function initMap(__zone, __w, __h)
   {
      CLogger.trace("CMap:initMap: " + __zone + " w=" + __w + " h=" + __h);
      this.coef = __w <= __h ? __h / this.mapHeight : __w / this.mapWidth;
      this.shiftX = (this.mapWidth - __w / this.coef) / 2;
      this.shiftY = (this.mapHeight - __h / this.coef) / 2;
      CLogger.trace("CMap:initMap: coef=" + this.coef + "  shiftX=" + this.shiftX + "  shiftY=" + this.shiftY);
      this.refreshMap("0000000000000000000000000");
      if(__zone == null || __zone == "")
      {
         this.mapImg_mc.gotoAndStop(1);
      }
      else
      {
         this.sZone = __zone;
         this.mapImg_mc.gotoAndStop(this.sZone);
         this.mapImg_mc._visible = true;
         this.sMap = this.root.User.getMap(this.sZone);
         this.refreshMap(this.sMap);
      }
   }
   function setCoordinates(__x, __y)
   {
      var _loc3_ = this.shiftX + __x / this.coef;
      var _loc2_ = this.shiftY + __y / this.coef;
      this.setMarker(_loc3_,_loc2_);
      _loc3_ = Math.floor(_loc3_ / this.xStep);
      _loc2_ = Math.floor(_loc2_ / this.yStep);
      var _loc4_ = _loc2_ * 5 + _loc3_;
      var _loc5_ = this.sMap.charAt(_loc4_);
      if(_loc5_ != null && _loc5_ == "0")
      {
         this.sMap = this.sMap.substr(0,_loc4_) + "1" + this.sMap.substr(_loc4_ + 1);
         this.root.User.setMap(this.sZone,this.sMap);
         this.refreshMap(this.sMap);
      }
   }
   function clickOnMap(__x, __y)
   {
      var _loc3_ = {x:Math.floor(__x * this.coef),y:Math.floor(__y * this.coef)};
      var _loc2_ = this.root.screenMng_mc.getTop();
      if(_loc2_.type == "zone" && _loc2_.container.container.isActive)
      {
         _loc2_.container.container.clickOnMap(_loc3_);
      }
   }
}
