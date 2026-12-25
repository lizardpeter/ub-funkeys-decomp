class Daikiri.World.WorldFactory
{
   function WorldFactory()
   {
   }
   function CreateWorld(tilesXML, terrainXML, staticObjectsXML, worldPath)
   {
      var _loc1_ = new Daikiri.World.World();
      _loc1_.Terrain = new Daikiri.World.Terrain.TerrainFactory().CreateTerrain(tilesXML, terrainXML);
      _loc1_.StaticObjectsBack = Daikiri.World.Objects.StaticObject.CreateStaticObjectsBack(staticObjectsXML);
      _loc1_.StaticObjectsFront = Daikiri.World.Objects.StaticObject.CreateStaticObjectsFront(staticObjectsXML);
      _loc1_.StaticObjects = _loc1_.StaticObjectsFront.concat(_loc1_.StaticObjectsBack);
      _loc1_.worldPath = worldPath;
      return _loc1_;
   }
}
