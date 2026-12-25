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
      for(var _loc4_ = 0; _loc4_ < _loc8_; _loc4_++)
      {
         _loc7_[_loc4_] = new Array(_loc9_);
         for(_loc1_ = 0; _loc1_ < terrainXML.childNodes.length; _loc1_++)
         {
            if(_loc4_ == terrainXML.childNodes[_loc1_].attributes.number)
            {
               for(_loc2_ = 0; _loc2_ < terrainXML.childNodes[_loc1_].childNodes.length; _loc2_++)
               {
                  _loc5_ = parseInt(terrainXML.childNodes[_loc1_].childNodes[_loc2_].attributes.number);
                  _loc6_ = terrainXML.childNodes[_loc1_].childNodes[_loc2_].attributes.tileId;
                  _loc7_[_loc4_][_loc5_] = _loc6_;
               }
               break;
            }
         }
      }
      return _loc7_;
   }
}
