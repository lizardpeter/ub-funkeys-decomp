package com.mockingbirdgames.funkeysapp.view
{
   import com.mockingbirdgames.funkeysapp.PlayerFacade;
   import com.mockingbirdgames.funkeysapp.model.FunkeysProxy;
   import com.mockingbirdgames.funkeysapp.model.GameProxy;
   import com.mockingbirdgames.funkeysapp.view.helpers.GameOverSequence;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.utils.setTimeout;
   import mx.core.MovieClipAsset;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import org.puremvc.as3.utilities.startupmanager.model.StartupMonitorProxy;
   
   public class PlayerMediator extends Mediator
   {
      
      public static const NAME:String = "PlayerMediator";
      
      private var currentGameOverSequence:GameOverSequence = null;
      
      private var monitor:StartupMonitorProxy;
      
      public function PlayerMediator(param1:Object)
      {
         super(NAME,param1);
         monitor = facade.retrieveProxy(StartupMonitorProxy.NAME) as StartupMonitorProxy;
         player.startGameWindowPulseEffect();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [StartupMonitorProxy.LOADING_PROGRESS,StartupMonitorProxy.LOADING_COMPLETE,StartupMonitorProxy.LOADING_FINISHED_INCOMPLETE,PlayerFacade.GAME_LOADING,PlayerFacade.GAME_LOADED,PlayerFacade.GAME_LOAD_FAILED,PlayerFacade.PAUSE_GAME,PlayerFacade.RESTART_GAME,PlayerFacade.GAME_OVER_WIN,PlayerFacade.GAME_OVER_LOSE];
      }
      
      protected function get player() : FunkeysGamePlayer
      {
         return viewComponent as FunkeysGamePlayer;
      }
      
      private function assignGameToView() : void
      {
         var _loc1_:GameProxy = facade.retrieveProxy(GameProxy.NAME) as GameProxy;
         player.gameWindow.game = _loc1_.game;
         player.sfxWinMusic = _loc1_.game.resourceLibrary.getSoundResourceById("ui-win-music");
         player.sfxLoseMusic = _loc1_.game.resourceLibrary.getSoundResourceById("ui-lose-music");
         var _loc2_:FunkeysProxy = facade.retrieveProxy(FunkeysProxy.NAME) as FunkeysProxy;
         player.gameWindow.gameEngine.sceneManager.sfxVolume = player.sfxVolume = _loc2_.getSoundFxLevel();
         player.gameWindow.gameEngine.sceneManager.musicVolume = player.musicVolume = _loc2_.getMusicLevel();
      }
      
      private function doRevealApp() : void
      {
         player.gameWindow.gameEngine.gameView.showMessages = true;
         player.gameWindow.gameEngine.gameView.showHud = false;
         player.gameWindow.gameEngine.sceneManager.muteMusic = false;
         player.viewStack.selectedChild = player.playerApp;
         sendNotification(PlayerFacade.RESTART_GAME);
      }
      
      private function notifyFinishedGame(param1:Boolean) : void
      {
         var _loc2_:FunkeysProxy = facade.retrieveProxy(FunkeysProxy.NAME) as FunkeysProxy;
         _loc2_.finishGame(true,player.gameWindow.gameEngine.sceneManager.score,param1);
      }
      
      private function doGameOver() : void
      {
         if(currentGameOverSequence)
         {
            currentGameOverSequence.reset();
         }
         var _loc1_:Class = player.gameWindow.getStyle("gameOverWinMovie") as Class;
         var _loc2_:MovieClipAsset = new _loc1_() as MovieClipAsset;
         player.callLater(startGameOverMovie,[_loc2_]);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:FunkeysProxy = null;
         switch(param1.getName())
         {
            case StartupMonitorProxy.LOADING_PROGRESS:
               trace("Loading progress: ",param1.getBody() as Number);
               break;
            case StartupMonitorProxy.LOADING_COMPLETE:
               trace("Loading complete.");
               break;
            case StartupMonitorProxy.LOADING_FINISHED_INCOMPLETE:
               trace("Loading finished incomplete.");
               break;
            case PlayerFacade.GAME_LOADING:
               trace("Loading game...");
               break;
            case PlayerFacade.GAME_LOADED:
               trace("Game loaded.");
               assignGameToView();
               revealApp();
               break;
            case PlayerFacade.GAME_LOAD_FAILED:
               trace("Failed to load game.");
               break;
            case PlayerFacade.PAUSE_GAME:
            case PlayerFacade.RESUME_GAME:
               trace("Pause game.");
               if(player.gameWindow.paused)
               {
                  player.gameWindow.paused = false;
                  player.stopGameWindowPulseEffect();
               }
               else
               {
                  player.gameWindow.paused = true;
                  player.startGameWindowPulseEffect();
               }
               break;
            case PlayerFacade.RESTART_GAME:
               trace("Reset game.");
               player.gameWindow.reset();
               player.gameWindow.paused = false;
               player.stopGameWindowPulseEffect();
               _loc2_ = facade.retrieveProxy(FunkeysProxy.NAME) as FunkeysProxy;
               _loc2_.startGame();
               break;
            case PlayerFacade.GAME_OVER_WIN:
               doGameOver();
               player.playSfx(player.sfxWinMusic,0,player.musicVolume);
               setTimeout(notifyFinishedGame,7500,true);
               break;
            case PlayerFacade.GAME_OVER_LOSE:
               player.playSfx(player.sfxLoseMusic,0,player.musicVolume);
               setTimeout(notifyFinishedGame,7500,false);
         }
      }
      
      private function startGameOverMovie(param1:MovieClipAsset) : void
      {
         var _loc2_:Loader = param1.getChildAt(0) as Loader;
         if(_loc2_.content)
         {
            currentGameOverSequence = new GameOverSequence(_loc2_.content as MovieClip);
            currentGameOverSequence.play(player.gameWindow.gameEngine);
         }
         else
         {
            player.callLater(startGameOverMovie,[param1]);
         }
      }
      
      private function revealApp() : void
      {
         setTimeout(doRevealApp,5000);
      }
   }
}

