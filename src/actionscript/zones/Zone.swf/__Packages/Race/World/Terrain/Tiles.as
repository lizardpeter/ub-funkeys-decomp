class Race.World.Terrain.Tiles
{
   function Tiles()
   {
   }
   static function CreateInstance(tilesXML)
   {
      Race.World.Terrain.Tiles.instance = new Race.World.Terrain.TilesFactory().CreateTiles(tilesXML);
      return Race.World.Terrain.Tiles.instance;
   }
   static function GetInstance()
   {
      return Race.World.Terrain.Tiles.instance;
   }
}
