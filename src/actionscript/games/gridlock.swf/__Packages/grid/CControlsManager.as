class grid.CControlsManager
{
   function CControlsManager()
   {
   }
   static function setOwner(_owner)
   {
      grid.CControlsManager.owner = _owner;
   }
   static function getOwner()
   {
      return grid.CControlsManager.owner;
   }
   static function getLevelContainer()
   {
      return grid.CControlsManager.getOwner().levelContainer;
   }
   static function getMainManager()
   {
      return grid.CControlsManager.getOwner()._cMain;
   }
}
