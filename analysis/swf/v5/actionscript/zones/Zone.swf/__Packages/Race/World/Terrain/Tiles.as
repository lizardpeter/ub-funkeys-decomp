class Race.World.Terrain.Tiles
{
   static var instance;
   function Tiles()
   {
   }
   static function CreateInstance(tilesXML)
   {
      instance = new Race.World.Terrain.TilesFactory().CreateTiles(tilesXML);
      return instance;
   }
   static function GetInstance()
   {
      return instance;
   }
}
