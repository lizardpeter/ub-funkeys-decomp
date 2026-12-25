class com.arkadium.pch.managers.CControlsManager
{
   function CControlsManager()
   {
   }
   static function setOwner(_owner)
   {
      com.arkadium.pch.managers.CControlsManager.owner = _owner;
   }
   static function getOwner()
   {
      return com.arkadium.pch.managers.CControlsManager.owner;
   }
   static function getTopSpokes()
   {
      return com.arkadium.pch.managers.CControlsManager.getOwner().topSpokes;
   }
   static function getBottomSpokes()
   {
      return com.arkadium.pch.managers.CControlsManager.getOwner().bottomSpokes;
   }
   static function getWheel()
   {
      return com.arkadium.pch.managers.CControlsManager.getOwner().wheel;
   }
   static function getSpinBar()
   {
      return com.arkadium.pch.managers.CControlsManager.getOwner().spinBar;
   }
   static function getScoresField()
   {
      return com.arkadium.pch.managers.CControlsManager.getOwner().txtScores;
   }
   static function getFlashLights()
   {
      return com.arkadium.pch.managers.CControlsManager.getOwner().lights;
   }
   static function getPreviewVideo()
   {
      return com.arkadium.pch.managers.CControlsManager.getOwner().previewVideo;
   }
}
