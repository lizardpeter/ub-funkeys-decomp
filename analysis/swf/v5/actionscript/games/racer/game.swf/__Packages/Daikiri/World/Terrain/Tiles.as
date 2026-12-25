class Daikiri.World.Terrain.Tiles
{
   static var instance;
   function Tiles()
   {
   }
   static function CreateInstance(tilesXML)
   {
      instance = new Daikiri.World.Terrain.TilesFactory().CreateTiles(tilesXML);
      return instance;
   }
   static function GetInstance()
   {
      return instance;
   }
}
