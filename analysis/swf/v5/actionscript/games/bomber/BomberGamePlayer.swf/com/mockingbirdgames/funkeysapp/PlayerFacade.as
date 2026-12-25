package com.mockingbirdgames.funkeysapp
{
   import com.mockingbirdgames.funkeysapp.controller.LoadGameAssetsCommand;
   import com.mockingbirdgames.funkeysapp.controller.PlayerStartupCommand;
   import com.mockingbirdgames.funkeysapp.controller.QuitGameCommand;
   import org.puremvc.as3.patterns.facade.Facade;
   import org.puremvc.as3.utilities.startupmanager.controller.StartupResourceFailedCommand;
   import org.puremvc.as3.utilities.startupmanager.controller.StartupResourceLoadedCommand;
   
   public class PlayerFacade extends Facade
   {
      
      public static const STARTUP:String = "startup";
      
      public static const GAME_LOADING:String = "gameLoading";
      
      public static const GAME_LOADED:String = "gameLoaded";
      
      public static const GAME_LOAD_FAILED:String = "gameLoadFailed";
      
      public static const PAUSE_GAME:String = "pauseGame";
      
      public static const RESUME_GAME:String = "resumeGame";
      
      public static const RESTART_GAME:String = "restartGame";
      
      public static const QUIT_GAME:String = "quitGame";
      
      public static const GAME_OVER_WIN:String = "gameOverWin";
      
      public static const GAME_OVER_LOSE:String = "gameOverLose";
      
      public function PlayerFacade()
      {
         super();
      }
      
      public static function getInstance() : PlayerFacade
      {
         if(instance == null)
         {
            instance = new PlayerFacade();
         }
         return instance as PlayerFacade;
      }
      
      override protected function initializeController() : void
      {
         super.initializeController();
         registerCommand(STARTUP,PlayerStartupCommand);
         registerCommand(GAME_LOADED,StartupResourceLoadedCommand);
         registerCommand(GAME_LOADED,LoadGameAssetsCommand);
         registerCommand(GAME_LOAD_FAILED,StartupResourceFailedCommand);
         registerCommand(QUIT_GAME,QuitGameCommand);
      }
      
      public function startup(param1:Object) : void
      {
         sendNotification(STARTUP,param1);
      }
   }
}

