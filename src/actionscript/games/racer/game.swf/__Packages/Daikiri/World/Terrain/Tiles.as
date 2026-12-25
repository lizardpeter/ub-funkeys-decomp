class Daikiri.World.Terrain.Tiles
{
   function Tiles()
   {
   }
   static function CreateInstance(tilesXML)
   {
      Daikiri.World.Terrain.Tiles.instance = new Daikiri.World.Terrain.TilesFactory().CreateTiles(tilesXML);
      return Daikiri.World.Terrain.Tiles.instance;
   }
   static function GetInstance()
   {
      return Daikiri.World.Terrain.Tiles.instance;
   }
}
