class Daikiri.Visualisation.Render.TileDisplayer
{
   var RenderMovieClip;
   var lastIndex;
   var tilemc;
   var world;
   var ColumsLength = 4;
   var RowsLength = 3;
   var TileWidth = 320;
   var TileHeight = 320;
   function TileDisplayer()
   {
   }
   function Initialize(renderMovieClip, w, tilesMovieClipName)
   {
      this.world = w;
      this.RenderMovieClip = renderMovieClip;
      this.tilemc = new Array();
      this.lastIndex = null;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.RowsLength)
      {
         this.tilemc[_loc3_] = new Array();
         _loc2_ = 0;
         while(_loc2_ < this.ColumsLength)
         {
            this.tilemc[_loc3_].push(renderMovieClip.Tiles.attachMovie(tilesMovieClipName,"prueba" + _loc2_ + _loc3_,renderMovieClip.Tiles.getNextHighestDepth()));
            this.tilemc[_loc3_][_loc2_].yFlipState = 0;
            this.tilemc[_loc3_][_loc2_].xFlipState = 0;
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function Render(x, y)
   {
      var _loc2_ = this.CalculateTileMatrixIndex(x,y);
      if(_loc2_.row == this.lastIndex.row && _loc2_.column == this.lastIndex.column)
      {
         return undefined;
      }
      if(this.lastIndex != null && Math.abs(_loc2_.column - this.lastIndex.column) <= 1 && Math.abs(_loc2_.row - this.lastIndex.row) <= 1)
      {
         this.RenderTilesNeighbourPosition(this.lastIndex,_loc2_);
         this.lastIndex = _loc2_;
      }
      else
      {
         this.RenderTilesFarAwayPosition(_loc2_);
         this.lastIndex = _loc2_;
      }
   }
   function RenderTilesFarAwayPosition(newIndex)
   {
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < this.RowsLength)
      {
         _loc2_ = 0;
         while(_loc2_ < this.ColumsLength)
         {
            this.tilemc[_loc3_][_loc2_]._y = (_loc3_ + newIndex.row + this.tilemc[_loc3_][_loc2_].yFlipState) * this.TileWidth;
            this.tilemc[_loc3_][_loc2_]._x = (_loc2_ + newIndex.column + this.tilemc[_loc3_][_loc2_].xFlipState) * this.TileHeight;
            this.SendTo(this.tilemc[_loc3_][_loc2_],_loc3_ + newIndex.row,_loc2_ + newIndex.column);
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function RenderTilesNeighbourPosition(lastIndex, newIndex)
   {
      var _loc4_;
      var _loc5_;
      if(newIndex.column - lastIndex.column == 1)
      {
         _loc4_ = 0;
         while(_loc4_ < this.RowsLength)
         {
            _loc5_ = this.tilemc[_loc4_].shift();
            this.tilemc[_loc4_].push(_loc5_);
            _loc5_._x = (newIndex.column + this.ColumsLength - 1 + _loc5_.xFlipState) * this.TileWidth;
            this.SendTo(_loc5_,_loc4_ + lastIndex.row,this.ColumsLength + newIndex.column - 1);
            _loc4_ = _loc4_ + 1;
         }
      }
      else if(newIndex.column - lastIndex.column == -1)
      {
         _loc4_ = 0;
         while(_loc4_ < this.RowsLength)
         {
            _loc5_ = this.tilemc[_loc4_].pop();
            this.tilemc[_loc4_].splice(0,0,_loc5_);
            _loc5_._x = (newIndex.column + _loc5_.xFlipState) * this.TileWidth;
            this.SendTo(_loc5_,_loc4_ + lastIndex.row,newIndex.column);
            _loc4_ = _loc4_ + 1;
         }
      }
      var _loc3_;
      if(newIndex.row - lastIndex.row == 1)
      {
         _loc5_ = this.tilemc.shift();
         this.tilemc.push(_loc5_);
         _loc3_ = 0;
         while(_loc3_ < _loc5_.length)
         {
            _loc5_[_loc3_]._y = (newIndex.row + this.RowsLength - 1 + _loc5_[_loc3_].yFlipState) * this.TileHeight;
            this.SendTo(_loc5_[_loc3_],this.RowsLength + newIndex.row - 1,_loc3_ + newIndex.column);
            _loc3_ = _loc3_ + 1;
         }
      }
      else if(newIndex.row - lastIndex.row == -1)
      {
         _loc5_ = this.tilemc.pop();
         this.tilemc.splice(0,0,_loc5_);
         _loc3_ = 0;
         while(_loc3_ < _loc5_.length)
         {
            _loc5_[_loc3_]._y = (newIndex.row + _loc5_[_loc3_].yFlipState) * this.TileHeight;
            this.SendTo(_loc5_[_loc3_],newIndex.row,_loc3_ + newIndex.column);
            _loc3_ = _loc3_ + 1;
         }
      }
   }
   function SendTo(mc, mValue, nValue)
   {
      var _loc7_ = this.world.Terrain.TileMatrix;
      var _loc3_ = this.world.Terrain.flipMatrix;
      var _loc6_ = _loc7_[mValue][nValue];
      mc.gotoAndStop(_loc6_ != undefined ? _loc6_ : this.world.Terrain.DefaultTileId);
      if(_loc3_[mValue][nValue] != undefined && _loc3_[mValue][nValue] >= 2)
      {
         if(mc.yFlipState != 1)
         {
            mc._yscale = -100;
            mc.yFlipState = 1;
            mc._y += this.TileHeight;
         }
      }
      else if(mc.yFlipState == 1)
      {
         mc._yscale = 100;
         mc.yFlipState = 0;
         mc._y -= this.TileHeight;
      }
      if(_loc3_[mValue][nValue] != undefined && _loc3_[mValue][nValue] % 2 == 1)
      {
         if(mc.xFlipState != 1)
         {
            mc._xscale = -100;
            mc.xFlipState = 1;
            mc._x += this.TileWidth;
         }
      }
      else if(mc.xFlipState == 1)
      {
         mc._xscale = 100;
         mc.xFlipState = 0;
         mc._x -= this.TileWidth;
      }
   }
   function CalculateTileMatrixIndex(x, y)
   {
      var _loc2_ = new Object();
      _loc2_.row = (y - y % this.TileHeight) / this.TileHeight;
      _loc2_.column = (x - x % this.TileWidth) / this.TileWidth;
      return _loc2_;
   }
}
