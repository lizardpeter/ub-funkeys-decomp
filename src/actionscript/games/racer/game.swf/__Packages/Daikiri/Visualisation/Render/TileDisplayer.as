class Daikiri.Visualisation.Render.TileDisplayer
{
   var ColumsLength = 4;
   var RowsLength = 3;
   var TileWidth = 320;
   var TileHeight = 320;
   function TileDisplayer()
   {
   }
   function Initialize(renderMovieClip, w, tilesMovieClipName) /*: 7 4 6 5 */
   {
      this.world = w;
      this.RenderMovieClip = renderMovieClip;
      this.tilemc = new Array();
      this.lastIndex = null;
      for(var _loc3_ = 0; _loc3_ < this.RowsLength; _loc3_++)
      {
         this.tilemc[_loc3_] = new Array();
         for(_loc2_ = 0; _loc2_ < this.ColumsLength; _loc2_++)
         {
            this.tilemc[_loc3_].push(renderMovieClip.Tiles.attachMovie(tilesMovieClipName, "prueba" + _loc2_ + _loc3_, renderMovieClip.Tiles.getNextHighestDepth()));
            this.tilemc[_loc3_][_loc2_].yFlipState = 0;
            this.tilemc[_loc3_][_loc2_].xFlipState = 0;
         }
      }
   }
   function Render(x, y) /*: 5 4 3 */
   {
      var _loc2_ = this.CalculateTileMatrixIndex(x, y);
      if(_loc2_.row == this.lastIndex.row && _loc2_.column == this.lastIndex.column)
      {
         return;
      }
      if(this.lastIndex != null && Math.abs(_loc2_.column - this.lastIndex.column) <= 1 && Math.abs(_loc2_.row - this.lastIndex.row) <= 1)
      {
         this.RenderTilesNeighbourPosition(this.lastIndex, _loc2_);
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
      for(var _loc3_ = 0; _loc3_ < this.RowsLength; _loc3_++)
      {
         for(_loc2_ = 0; _loc2_ < this.ColumsLength; _loc2_++)
         {
            this.tilemc[_loc3_][_loc2_]._y = (_loc3_ + newIndex.row + this.tilemc[_loc3_][_loc2_].yFlipState) * this.TileWidth;
            this.tilemc[_loc3_][_loc2_]._x = (_loc2_ + newIndex.column + this.tilemc[_loc3_][_loc2_].xFlipState) * this.TileHeight;
            this.SendTo(this.tilemc[_loc3_][_loc2_], _loc3_ + newIndex.row, _loc2_ + newIndex.column);
         }
      }
   }
   function RenderTilesNeighbourPosition(lastIndex, newIndex)
   {
      if(newIndex.column - lastIndex.column == 1)
      {
         for(_loc4_ = 0; _loc4_ < this.RowsLength; _loc4_++)
         {
            _loc5_ = this.tilemc[_loc4_].shift();
            this.tilemc[_loc4_].push(_loc5_);
            _loc5_._x = (newIndex.column + this.ColumsLength - 1 + _loc5_.xFlipState) * this.TileWidth;
            this.SendTo(_loc5_, _loc4_ + lastIndex.row, this.ColumsLength + newIndex.column - 1);
         }
      }
      else if(newIndex.column - lastIndex.column == -1)
      {
         for(_loc4_ = 0; _loc4_ < this.RowsLength; _loc4_++)
         {
            _loc5_ = this.tilemc[_loc4_].pop();
            this.tilemc[_loc4_].splice(0, 0, _loc5_);
            _loc5_._x = (newIndex.column + _loc5_.xFlipState) * this.TileWidth;
            this.SendTo(_loc5_, _loc4_ + lastIndex.row, newIndex.column);
         }
      }
      if(newIndex.row - lastIndex.row == 1)
      {
         _loc5_ = this.tilemc.shift();
         this.tilemc.push(_loc5_);
         for(_loc3_ = 0; _loc3_ < _loc5_.length; _loc3_++)
         {
            _loc5_[_loc3_]._y = (newIndex.row + this.RowsLength - 1 + _loc5_[_loc3_].yFlipState) * this.TileHeight;
            this.SendTo(_loc5_[_loc3_], this.RowsLength + newIndex.row - 1, _loc3_ + newIndex.column);
         }
      }
      else if(newIndex.row - lastIndex.row == -1)
      {
         _loc5_ = this.tilemc.pop();
         this.tilemc.splice(0, 0, _loc5_);
         for(_loc3_ = 0; _loc3_ < _loc5_.length; _loc3_++)
         {
            _loc5_[_loc3_]._y = (newIndex.row + _loc5_[_loc3_].yFlipState) * this.TileHeight;
            this.SendTo(_loc5_[_loc3_], newIndex.row, _loc3_ + newIndex.column);
         }
      }
   }
   function SendTo(mc, mValue, nValue)
   {
      var _loc7_ = this.world.Terrain.TileMatrix;
      var _loc3_ = this.world.Terrain.flipMatrix;
      var _loc6_ = _loc7_[mValue][nValue];
      mc.gotoAndStop(_loc6_ == undefined ? this.world.Terrain.DefaultTileId : _loc6_);
      if(_loc3_[mValue][nValue] != undefined && _loc3_[mValue][nValue] >= 2)
      {
         if(mc.yFlipState == 1)
         {
         }
         else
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
      else
      {
      }
      if(_loc3_[mValue][nValue] != undefined && _loc3_[mValue][nValue] % 2 == 1)
      {
         if(mc.xFlipState == 1)
         {
         }
         else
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
      else
      {
      }
   }
   function CalculateTileMatrixIndex(x, y) /*: 5 4 3 */
   {
      var _loc2_ = new Object();
      _loc2_.row = (y - y % this.TileHeight) / this.TileHeight;
      _loc2_.column = (x - x % this.TileWidth) / this.TileWidth;
      return _loc2_;
   }
}
