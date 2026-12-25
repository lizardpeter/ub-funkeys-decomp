class Race.World.WorldFactory
{
   function WorldFactory()
   {
   }
   function CreateWorld(tilesXML, terrainXML, staticObjectsXML, worldPath)
   {
      var _loc1_ = new Race.World.World();
      _loc1_.Terrain = new Race.World.Terrain.TerrainFactory().CreateTerrain(tilesXML, terrainXML);
      _loc1_.StaticObjectsBack = Race.World.Objects.StaticObject.CreateStaticObjectsBack(staticObjectsXML);
      _loc1_.StaticObjectsFront = Race.World.Objects.StaticObject.CreateStaticObjectsFront(staticObjectsXML);
      _loc1_.worldPath = worldPath;
      return _loc1_;
   }
}
