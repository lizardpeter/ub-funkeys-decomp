package com.mockingbirdgames.funkeysapp
{
   import com.mockingbirdgames.funkeysapp.controller.AppStartupCommand;
   import com.mockingbirdgames.funkeysapp.controller.ChangeSceneBackgroundCommand;
   import com.mockingbirdgames.funkeysapp.controller.ChangeSceneGoalCommand;
   import com.mockingbirdgames.funkeysapp.controller.ChangeSceneSizeCommand;
   import com.mockingbirdgames.funkeysapp.controller.ClearSceneCommand;
   import com.mockingbirdgames.funkeysapp.controller.LoadGamekitAssetsCommand;
   import com.mockingbirdgames.funkeysapp.controller.QuitGameCommand;
   import com.mockingbirdgames.funkeysapp.controller.SaveGameCommand;
   import org.puremvc.as3.patterns.facade.Facade;
   import org.puremvc.as3.utilities.startupmanager.controller.StartupResourceFailedCommand;
   import org.puremvc.as3.utilities.startupmanager.controller.StartupResourceLoadedCommand;
   
   public class ApplicationFacade extends Facade
   {
      
      public static const STARTUP:String = "startup";
      
      public static const GAMEKIT_LOADING:String = "gamekitLoading";
      
      public static const GAMEKIT_LOADED:String = "gamekitLoaded";
      
      public static const GAMEKIT_LOAD_FAILED:String = "gamekitLoadFailed";
      
      public static const CLEAR_SCENE:String = "clearScene";
      
      public static const CHANGE_SCENE_SIZE:String = "changeSceneSize";
      
      public static const CHANGE_SCENE_BACKGROUND:String = "changeSceneBackground";
      
      public static const CHANGE_SCENE_GOAL:String = "changeSceneGoal";
      
      public static const FREEZE_SCENE:String = "freezeScene";
      
      public static const RESET_SCENE:String = "resetScene";
      
      public static const PAUSE_SCENE:String = "pauseScene";
      
      public static const RESTART_SCENE:String = "restartScene";
      
      public static const SHOW_BIG_PICTURE:String = "showBigPicture";
      
      public static const HIDE_BIG_PICTURE:String = "hideBigPicture";
      
      public static const SHOW_HELP:String = "showHelp";
      
      public static const SAVE_GAME:String = "saveGame";
      
      public static const GRAB_THUMBNAIL:String = "grabThumbanil";
      
      public static const QUIT_GAME:String = "quitGame";
      
      public static const SHOW_MAP_PAGE:String = "showMapPage";
      
      public static const SHOW_GOAL_PAGE:String = "showGoalPage";
      
      public static const SHOW_BUILD_PAGE:String = "showBuildPage";
      
      public static const SHOW_TEST_PAGE:String = "showTestPage";
      
      public static const SHOW_SAVE_PAGE:String = "showSavePage";
      
      public static const GRABBER_TOOL:String = "grabberTool";
      
      public static const ERASER_TOOL:String = "eraserTool";
      
      public static const FLIPPER_TOOL:String = "flipperTool";
      
      public static const GAME_OVER_WIN:String = "gameOverWin";
      
      public static const GAME_OVER_LOSE:String = "gameOverLose";
      
      public static const FUNKEY_CHANGED:String = "funkeyChanged";
      
      public function ApplicationFacade()
      {
         super();
      }
      
      public static function getInstance() : ApplicationFacade
      {
         if(instance == null)
         {
            instance = new ApplicationFacade();
         }
         return instance as ApplicationFacade;
      }
      
      override protected function initializeController() : void
      {
         super.initializeController();
         registerCommand(STARTUP,AppStartupCommand);
         registerCommand(GAMEKIT_LOADED,StartupResourceLoadedCommand);
         registerCommand(GAMEKIT_LOADED,LoadGamekitAssetsCommand);
         registerCommand(GAMEKIT_LOAD_FAILED,StartupResourceFailedCommand);
         registerCommand(CLEAR_SCENE,ClearSceneCommand);
         registerCommand(CHANGE_SCENE_SIZE,ChangeSceneSizeCommand);
         registerCommand(CHANGE_SCENE_BACKGROUND,ChangeSceneBackgroundCommand);
         registerCommand(CHANGE_SCENE_GOAL,ChangeSceneGoalCommand);
         registerCommand(SAVE_GAME,SaveGameCommand);
         registerCommand(QUIT_GAME,QuitGameCommand);
      }
      
      public function startup(param1:Object) : void
      {
         sendNotification(STARTUP,param1);
      }
   }
}

