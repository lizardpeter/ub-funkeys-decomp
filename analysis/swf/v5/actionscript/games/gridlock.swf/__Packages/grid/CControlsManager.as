class grid.CControlsManager
{
   static var owner;
   function CControlsManager()
   {
   }
   static function setOwner(_owner)
   {
      owner = _owner;
   }
   static function getOwner()
   {
      return owner;
   }
   static function getLevelContainer()
   {
      return getOwner().levelContainer;
   }
   static function getMainManager()
   {
      return getOwner()._cMain;
   }
}
