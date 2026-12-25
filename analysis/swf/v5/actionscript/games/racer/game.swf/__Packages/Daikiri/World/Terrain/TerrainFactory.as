class Daikiri.World.Terrain.TerrainFactory
{
   var flipMatrix;
   function TerrainFactory()
   {
   }
   function CreateTerrain(tilesXML, terrainXML)
   {
      var _loc2_ = new Daikiri.World.Terrain.Terrain();
      _loc2_.Tiles = new Daikiri.World.Terrain.TilesFactory().CreateTiles(tilesXML);
      _loc2_.DefaultTileId = terrainXML.attributes.defaultTileId;
      _loc2_.TileMatrix = this.GetTileMatrix(terrainXML);
      _loc2_.flipMatrix = this.flipMatrix;
      _loc2_.Width = _loc2_.TileMatrix[0].length * 320;
      _loc2_.Height = _loc2_.TileMatrix.length * 320;
      return _loc2_;
   }
   function GetTileMatrix(terrainXML)
   {
      var _loc10_ = parseInt(terrainXML.attributes.rows);
      var _loc9_ = parseInt(terrainXML.attributes.columns);
      var _loc8_ = new Array(_loc10_);
      this.flipMatrix = new Array(_loc10_);
      var _loc4_ = 0;
      var _loc2_;
      var _loc3_;
      var _loc6_;
      var _loc7_;
      while(_loc4_ < _loc10_)
      {
         _loc8_[_loc4_] = new Array(_loc9_);
         this.flipMatrix[_loc4_] = new Array(_loc9_);
         _loc2_ = 0;
         while(_loc2_ < terrainXML.childNodes.length)
         {
            if(_loc4_ == terrainXML.childNodes[_loc2_].attributes.n)
            {
               _loc3_ = 0;
               while(_loc3_ < terrainXML.childNodes[_loc2_].childNodes.length)
               {
                  _loc6_ = parseInt(terrainXML.childNodes[_loc2_].childNodes[_loc3_].attributes.n);
                  _loc7_ = terrainXML.childNodes[_loc2_].childNodes[_loc3_].attributes.Id;
                  _loc8_[_loc4_][_loc6_] = _loc7_;
                  if(terrainXML.childNodes[_loc2_].childNodes[_loc3_].attributes.vF == "1")
                  {
                     if(terrainXML.childNodes[_loc2_].childNodes[_loc3_].attributes.hF == "1")
                     {
                        this.flipMatrix[_loc4_][_loc6_] = 3;
                     }
                     else
                     {
                        this.flipMatrix[_loc4_][_loc6_] = 2;
                     }
                  }
                  else if(terrainXML.childNodes[_loc2_].childNodes[_loc3_].attributes.hF == "1")
                  {
                     this.flipMatrix[_loc4_][_loc6_] = 1;
                  }
                  else
                  {
                     this.flipMatrix[_loc4_][_loc6_] = 0;
                  }
                  _loc3_ = _loc3_ + 1;
               }
               break;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      return _loc8_;
   }
}
