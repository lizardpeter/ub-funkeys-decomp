class Race.World.Terrain.TerrainFactory
{
   function TerrainFactory()
   {
   }
   function CreateTerrain(tilesXML, terrainXML)
   {
      var _loc2_ = new Race.World.Terrain.Terrain();
      _loc2_.Tiles = new Race.World.Terrain.TilesFactory().CreateTiles(tilesXML);
      _loc2_.DefaultTileId = terrainXML.attributes.defaultTileId;
      _loc2_.TileMatrix = this.GetTileMatrix(terrainXML);
      _loc2_.Width = _loc2_.TileMatrix[0].length * 220;
      _loc2_.Height = _loc2_.TileMatrix.length * 220;
      return _loc2_;
   }
   function GetTileMatrix(terrainXML)
   {
      var _loc8_ = parseInt(terrainXML.attributes.rows);
      var _loc9_ = parseInt(terrainXML.attributes.columns);
      var _loc7_ = new Array(_loc8_);
      var _loc4_ = 0;
      var _loc1_;
      var _loc2_;
      var _loc5_;
      var _loc6_;
      while(_loc4_ < _loc8_)
      {
         _loc7_[_loc4_] = new Array(_loc9_);
         _loc1_ = 0;
         while(_loc1_ < terrainXML.childNodes.length)
         {
            if(_loc4_ == terrainXML.childNodes[_loc1_].attributes.number)
            {
               _loc2_ = 0;
               while(_loc2_ < terrainXML.childNodes[_loc1_].childNodes.length)
               {
                  _loc5_ = parseInt(terrainXML.childNodes[_loc1_].childNodes[_loc2_].attributes.number);
                  _loc6_ = terrainXML.childNodes[_loc1_].childNodes[_loc2_].attributes.tileId;
                  _loc7_[_loc4_][_loc5_] = _loc6_;
                  _loc2_ = _loc2_ + 1;
               }
               break;
            }
            _loc1_ = _loc1_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      return _loc7_;
   }
}
