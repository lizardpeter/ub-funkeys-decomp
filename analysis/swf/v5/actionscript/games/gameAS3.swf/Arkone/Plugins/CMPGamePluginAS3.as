package Arkone.Plugins
{
   public class CMPGamePluginAS3
   {
      
      private var gameData:Object;
      
      private var Comm:CCommunicatorAS3;
      
      public function CMPGamePluginAS3(param1:CCommunicatorAS3, param2:Object)
      {
         super();
         this.Comm = param1;
         this.gameData = param2;
      }
      
      public function getGameData() : Object
      {
         return this.gameData;
      }
   }
}

