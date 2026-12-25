class game.DynamicBackground extends MovieClip
{
   function DynamicBackground()
   {
      super();
      this.m_pTiles = null;
   }
   function createBackground(nMaxRows, nMaxCols) /*: 7 6 5 */
   {
      this.m_pTiles = new Array(nMaxRows * nMaxCols);
      var _loc2_ = 0;
      for(var _loc4_ = 0; _loc4_ < nMaxRows; _loc4_++)
      {
         for(_loc3_ = 0; _loc3_ < nMaxCols; _loc3_++)
         {
            this.m_pTiles[_loc2_] = this.stg_mcTileContainer.attachMovie("MC_BKGTile", "Tile" + _loc2_, this.stg_mcTileContainer.getNextHighestDepth());
            this.m_pTiles[_loc2_].stop();
            this.m_pTiles[_loc2_]._x = _loc3_ * 45;
            this.m_pTiles[_loc2_]._y = _loc4_ * 45;
            _loc2_++;
         }
      }
   }
   function changeBackground(nIndex)
   {
      for(var _loc2_ = 0; _loc2_ < this.m_pTiles.length; _loc2_++)
      {
         this.m_pTiles[_loc2_].gotoAndStop(nIndex);
      }
   }
}
