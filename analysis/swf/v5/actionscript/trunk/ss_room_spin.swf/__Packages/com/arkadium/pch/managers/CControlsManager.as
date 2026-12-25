class com.arkadium.pch.managers.CControlsManager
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
   static function getTopSpokes()
   {
      return getOwner().topSpokes;
   }
   static function getBottomSpokes()
   {
      return getOwner().bottomSpokes;
   }
   static function getWheel()
   {
      return getOwner().wheel;
   }
   static function getSpinBar()
   {
      return getOwner().spinBar;
   }
   static function getScoresField()
   {
      return getOwner().txtScores;
   }
   static function getFlashLights()
   {
      return getOwner().lights;
   }
   static function getPreviewVideo()
   {
      return getOwner().previewVideo;
   }
}
