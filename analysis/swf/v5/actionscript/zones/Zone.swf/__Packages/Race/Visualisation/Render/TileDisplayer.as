class Race.Visualisation.Render.TileDisplayer
{
   var RenderMovieClip;
   var lastIndex;
   var tilemc;
   var world;
   var ColumsLength = 4;
   var RowsLength = 6;
   var TileWidth = 220;
   var TileHeight = 220;
   function TileDisplayer()
   {
   }
   function Initialize(renderMovieClip, w, tilesMovieClipName)
   {
      this.world = w;
      this.RenderMovieClip = renderMovieClip;
      this.tilemc = new Array();
      this.lastIndex = null;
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
            this.tilemc[_loc3_][_loc2_]._y = (_loc3_ + newIndex.row) * this.TileWidth;
            this.tilemc[_loc3_][_loc2_]._x = (_loc2_ + newIndex.column) * this.TileHeight;
            this.SendTo(this.tilemc[_loc3_][_loc2_],this.world.Terrain.TileMatrix,_loc3_ + newIndex.row,_loc2_ + newIndex.column);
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
            _loc5_._x = (newIndex.column + this.ColumsLength - 1) * this.TileWidth;
            this.SendTo(_loc5_,this.world.Terrain.TileMatrix,_loc4_ + lastIndex.row,this.ColumsLength + newIndex.column - 1);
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
            _loc5_._x = newIndex.column * this.TileWidth;
            this.SendTo(_loc5_,this.world.Terrain.TileMatrix,_loc4_ + lastIndex.row,newIndex.column);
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
            _loc5_[_loc3_]._y = (newIndex.row + this.RowsLength - 1) * this.TileHeight;
            this.SendTo(_loc5_[_loc3_],this.world.Terrain.TileMatrix,this.RowsLength + newIndex.row - 1,_loc3_ + newIndex.column);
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
            _loc5_[_loc3_]._y = newIndex.row * this.TileHeight;
            this.SendTo(_loc5_[_loc3_],this.world.Terrain.TileMatrix,newIndex.row,_loc3_ + newIndex.column);
            _loc3_ = _loc3_ + 1;
         }
      }
   }
   function SendTo(mc, tileMatrix, mValue, nValue)
   {
      var _loc2_ = tileMatrix[mValue][nValue];
      mc.gotoAndStop(_loc2_ != undefined ? _loc2_ : this.world.Terrain.DefaultTileId);
   }
   function CalculateTileMatrixIndex(x, y)
   {
      var _loc2_ = new Object();
      _loc2_.row = (y - y % this.TileHeight) / this.TileHeight;
      _loc2_.column = (x - x % this.TileWidth) / this.TileWidth;
      return _loc2_;
   }
}
