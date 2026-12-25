class zone.CZoneBG extends MovieClip
{
   var IS_SOLID;
   var PATH_TILES;
   var container_mc;
   var currTile;
   var nTileHeight;
   var nTileWidth;
   var nViewHeight;
   var nViewWidth;
   var nXTileCnt;
   var nXTileMax;
   var nYTileCnt;
   var nYTileMax;
   var nZoneHeight;
   var nZoneWidth;
   var onEnterFrame;
   var owner;
   var root;
   var tiles_array;
   function CZoneBG()
   {
      super();
      this.owner = this._parent._parent;
      this.root = this.owner.root;
      this.nZoneWidth = 4000;
      this.nZoneHeight = 3000;
      this.nTileWidth = 800;
      this.nTileHeight = 600;
      this.nViewWidth = 2400;
      this.nViewHeight = 1800;
      this.nXTileCnt = 3;
      this.nYTileCnt = 3;
      this.nXTileMax = 5;
      this.nYTileMax = 5;
      this.PATH_TILES = "";
      this.IS_SOLID = false;
      this.tiles_array = new Array();
      this.currTile = {x:-1,y:-1};
      if(this.container_mc == null)
      {
         this.createEmptyMovieClip("container_mc",100);
      }
   }
   function init(__path, __zw, __zh, __tw, __th, __vw, __vh)
   {
      if(__path != null)
      {
         this.PATH_TILES = __path;
      }
      if(__zw != null)
      {
         this.nZoneWidth = __zw;
      }
      if(__zh != null)
      {
         this.nZoneHeight = __zh;
      }
      if(__tw != null)
      {
         this.nTileWidth = __tw;
      }
      if(__th != null)
      {
         this.nTileHeight = __th;
      }
      if(__vw != null)
      {
         this.nViewWidth = __vw;
      }
      if(__vh != null)
      {
         this.nViewHeight = __vh;
      }
      this.nXTileCnt = Math.ceil(this.nViewWidth / this.nTileWidth);
      this.nYTileCnt = Math.ceil(this.nViewHeight / this.nTileHeight);
      this.nXTileMax = Math.ceil(this.nZoneWidth / this.nTileWidth);
      this.nYTileMax = Math.ceil(this.nZoneHeight / this.nTileHeight);
      this.IS_SOLID = false;
   }
   function setViewPoint(__x, __y)
   {
      if(this.IS_SOLID)
      {
         return undefined;
      }
      var _loc10_ = {x:Math.floor(__x / this.nTileWidth),y:Math.floor(__y / this.nTileHeight)};
      if(this.currTile.x == _loc10_.x && this.currTile.y == _loc10_.y)
      {
         return undefined;
      }
      var _loc9_ = {};
      _loc9_.x = _loc10_.x - Math.floor(this.nXTileCnt / 2) >= 0 ? _loc10_.x - Math.floor(this.nXTileCnt / 2) : 0;
      _loc9_.y = _loc10_.y - Math.floor(this.nYTileCnt / 2) >= 0 ? _loc10_.y - Math.floor(this.nYTileCnt / 2) : 0;
      var _loc8_ = {};
      _loc8_.x = _loc10_.x + Math.floor(this.nXTileCnt / 2) < this.nXTileMax ? _loc10_.x + Math.floor(this.nXTileCnt / 2) : this.nXTileMax - 1;
      _loc8_.y = _loc10_.y + Math.floor(this.nYTileCnt / 2) < this.nYTileMax ? _loc10_.y + Math.floor(this.nYTileCnt / 2) : this.nYTileMax - 1;
      this.unloadTiles(_loc9_,_loc8_);
      var _loc2_;
      var _loc5_ = _loc9_.y;
      var _loc3_;
      var _loc6_;
      var _loc4_;
      var _loc7_;
      while(_loc5_ <= _loc8_.y)
      {
         _loc3_ = _loc9_.x;
         while(_loc3_ <= _loc8_.x)
         {
            _loc6_ = "mc_" + _loc3_ + "_" + _loc5_;
            _loc2_ = this[_loc6_];
            if(_loc2_ == null)
            {
               _loc4_ = this.getNextHighestDepth();
               _loc4_ = _loc4_ >= 0 ? _loc4_ : 100;
               _loc2_ = this.createEmptyMovieClip(_loc6_,_loc4_);
               _loc2_._x = Math.floor(_loc3_ * this.nTileWidth);
               _loc2_._y = Math.floor(_loc5_ * this.nTileHeight);
               _loc2_.x = _loc3_;
               _loc2_.y = _loc5_;
               this.tiles_array.push(_loc2_);
               _loc7_ = _loc2_.createEmptyMovieClip("container_mc",1);
               _loc7_.loadMovie(this.PATH_TILES + (_loc5_ + "_" + _loc3_ + ".jpg"));
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
      this.currTile.x = _loc10_.x;
      this.currTile.y = _loc10_.y;
   }
   function unloadTiles(__start, __end)
   {
      var _loc5_ = this.tiles_array.length;
      var _loc2_ = _loc5_ - 1;
      while(_loc2_ >= 0)
      {
         if(!(this.tiles_array[_loc2_].x >= __start.x && this.tiles_array[_loc2_].x <= __end.x && this.tiles_array[_loc2_].y >= __start.y && this.tiles_array[_loc2_].y <= __end.y))
         {
            this.tiles_array[_loc2_].removeMovieClip();
            this.tiles_array.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function loadSolidLayout(__url)
   {
      this.container_mc.loadMovie(__url);
      this.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
         {
            this._parent._parent.onMapLoad();
            delete this.onEnterFrame;
         }
      };
      this.IS_SOLID = true;
   }
}
