class game.DynamicBackground extends MovieClip
{
   var m_pTiles;
   var stg_mcTileContainer;
   function DynamicBackground()
   {
      super();
      this.m_pTiles = null;
   }
   function createBackground(nMaxRows, nMaxCols)
   {
      this.m_pTiles = new Array(nMaxRows * nMaxCols);
      var _loc2_ = 0;
      var _loc4_ = 0;
      var _loc3_;
      while(_loc4_ < nMaxRows)
      {
         _loc3_ = 0;
         while(_loc3_ < nMaxCols)
         {
            this.m_pTiles[_loc2_] = this.stg_mcTileContainer.attachMovie("MC_BKGTile","Tile" + _loc2_,this.stg_mcTileContainer.getNextHighestDepth());
            this.m_pTiles[_loc2_].stop();
            this.m_pTiles[_loc2_]._x = _loc3_ * 45;
            this.m_pTiles[_loc2_]._y = _loc4_ * 45;
            _loc2_ = _loc2_ + 1;
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function changeBackground(nIndex)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.m_pTiles.length)
      {
         this.m_pTiles[_loc2_].gotoAndStop(nIndex);
         _loc2_ = _loc2_ + 1;
      }
   }
}
