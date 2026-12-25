class CMap extends MovieClip
{
   var PATH_ZONE;
   var mapHeight;
   var mapImg_mc;
   var mapWidth;
   var marker_mc;
   var onEnterFrame;
   var owner;
   var root;
   var sZone;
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
      if(utils.storages.CStaticStorage == undefined)
      {
         this.PATH_ZONE = "";
      }
      else
      {
         this.PATH_ZONE = String(utils.storages.CStaticStorage.getData("PATH_ZONE",""));
      }
      this.sZone = "";
      this.mapWidth = 260;
      this.mapHeight = 190;
      this.xCnt = 5;
      this.yCnt = 5;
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
      CLogger.trace("refreshMap: " + __map);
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
   function setMarker(__crd)
   {
      var _loc2_ = 15.38461;
      this.marker_mc._x = this.mapImg_mc._x + Math.floor(__crd.x / _loc2_);
      this.marker_mc._y = this.mapImg_mc._y + Math.floor(__crd.y / _loc2_);
   }
   function initMap(__name, __map)
   {
      if(__name == undefined || __name == "")
      {
         return undefined;
      }
      this.refreshMap("0000000000000000000000000");
      this.sZone = __name;
      this.mapImg_mc.gotoAndStop(this.sZone);
      this.mapImg_mc._visible = true;
      this.refreshMap(__map);
   }
}
