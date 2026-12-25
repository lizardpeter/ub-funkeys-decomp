function onSettingsChange(setting)
{
   switch(setting)
   {
      case "tables":
         _root.attachMovie("mcTableWindow","mcTableWindow",100000);
         break;
      case "cues":
         _root.attachMovie("mcCueWindow","mcCueWindow",100000);
         break;
      case "icons":
         _root.attachMovie("mcAvatars","mcAvatars",100000);
         break;
      case "sidekicks":
         _root.attachMovie("mcDrinksWindow","mcDrinksWindow",100000);
         break;
      case "how2play":
         getURL("javascript:helpWindow()");
         break;
      case "leadlines":
         if(nShootGuide == 0)
         {
            nShootGuide = 1;
         }
         else
         {
            nShootGuide = 0;
         }
      default:
         return;
   }
}
