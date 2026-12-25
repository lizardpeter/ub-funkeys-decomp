package com.mockingbirdgames.funkeysapp.view
{
   import com.gskinner.motion.GTween;
   import com.mockingbirdgames.controls.SpriteThumbCursor;
   import com.mockingbirdgames.controls.SpriteThumbnail;
   import com.mockingbirdgames.document.Resource;
   import com.mockingbirdgames.funkeysapp.ApplicationFacade;
   import com.mockingbirdgames.funkeysapp.model.FunkeysProxy;
   import com.mockingbirdgames.funkeysapp.model.GamekitProxy;
   import com.mockingbirdgames.funkeysapp.model.vo.FunkeyDetailsVO;
   import com.mockingbirdgames.funkeysapp.view.helpers.GameOverSequence;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import mx.collections.ArrayCollection;
   import mx.core.MovieClipAsset;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import org.puremvc.as3.utilities.startupmanager.model.StartupMonitorProxy;
   
   public class ApplicationMediator extends Mediator
   {
      
      public static const NAME:String = "ApplicationMediator";
      
      private var currentGameOverSequence:GameOverSequence = null;
      
      private var showingBigPicture:Boolean = false;
      
      private var monitor:StartupMonitorProxy;
      
      public function ApplicationMediator(param1:Object)
      {
         super(NAME,param1);
         monitor = facade.retrieveProxy(StartupMonitorProxy.NAME) as StartupMonitorProxy;
         app.startGameWindowPulseEffect();
      }
      
      protected function get app() : FunkeysGamekitApp
      {
         return viewComponent as FunkeysGamekitApp;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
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
            case ApplicationFacade.GAMEKIT_LOADING:
               trace("Loading gamekit...");
               break;
            case ApplicationFacade.GAMEKIT_LOADED:
               trace("Gamekit loaded.");
               assignGamekitToView();
               sendNotification(ApplicationFacade.SHOW_MAP_PAGE);
               revealApp();
               break;
            case ApplicationFacade.GAMEKIT_LOAD_FAILED:
               trace("Failed to load gamekit.");
               break;
            case ApplicationFacade.FREEZE_SCENE:
            case ApplicationFacade.PAUSE_SCENE:
               trace("Pause scene.");
               if(app.gameWindow.paused)
               {
                  app.gameWindow.paused = false;
                  app.stopGameWindowPulseEffect();
               }
               else
               {
                  app.gameWindow.paused = true;
                  app.startGameWindowPulseEffect();
               }
               break;
            case ApplicationFacade.RESET_SCENE:
            case ApplicationFacade.RESTART_SCENE:
               trace("Reset scene.");
               if(currentGameOverSequence)
               {
                  currentGameOverSequence.reset();
               }
               app.gameWindow.reset();
               app.startGameWindowPulseEffect();
               break;
            case ApplicationFacade.SHOW_MAP_PAGE:
               trace("Show map page.");
               if(currentGameOverSequence)
               {
                  currentGameOverSequence.reset();
               }
               app.topLevelNav.selectedChild = app.mapPage;
               app.gameWindow.goalsEnabled = false;
               app.gameWindow.gameEngine.gameView.showMessages = false;
               app.gameWindow.gameEngine.sceneManager.muteMusic = true;
               app.continueSfx(app.sfxBuildMusic,int.MAX_VALUE,app.musicVolume);
               break;
            case ApplicationFacade.SHOW_GOAL_PAGE:
               trace("Show goal page.");
               if(currentGameOverSequence)
               {
                  currentGameOverSequence.reset();
               }
               app.topLevelNav.selectedChild = app.goalPage;
               app.gameWindow.goalsEnabled = false;
               app.gameWindow.gameEngine.gameView.showMessages = false;
               app.gameWindow.gameEngine.sceneManager.muteMusic = true;
               app.continueSfx(app.sfxBuildMusic,int.MAX_VALUE,app.musicVolume);
               break;
            case ApplicationFacade.SHOW_BUILD_PAGE:
               trace("Show build page.");
               if(currentGameOverSequence)
               {
                  currentGameOverSequence.reset();
               }
               app.topLevelNav.selectedChild = app.buildPage;
               app.gameWindow.goalsEnabled = false;
               app.gameWindow.gameEngine.gameView.showMessages = false;
               app.gameWindow.gameEngine.sceneManager.muteMusic = true;
               app.continueSfx(app.sfxBuildMusic,int.MAX_VALUE,app.musicVolume);
               break;
            case ApplicationFacade.SHOW_TEST_PAGE:
               trace("Show test page.");
               app.topLevelNav.selectedChild = app.testPage;
               app.gameWindow.goalsEnabled = true;
               app.gameWindow.gameEngine.gameView.showHud = false;
               app.gameWindow.gameEngine.gameView.showMessages = true;
               app.gameWindow.gameEngine.sceneManager.muteMusic = false;
               app.gameWindow.reset();
               app.stopSfx(app.sfxBuildMusic);
               break;
            case ApplicationFacade.SHOW_SAVE_PAGE:
               trace("Show save page.");
               if(currentGameOverSequence)
               {
                  currentGameOverSequence.reset();
               }
               app.topLevelNav.selectedChild = app.savePage;
               app.gameWindow.goalsEnabled = false;
               app.gameWindow.gameEngine.gameView.showMessages = false;
               app.gameWindow.reset();
               app.gameWindow.gameEngine.sceneManager.muteMusic = true;
               app.continueSfx(app.sfxBuildMusic,int.MAX_VALUE,app.musicVolume);
               break;
            case ApplicationFacade.SHOW_BIG_PICTURE:
               trace("Show big picture.");
               showBigPicture();
               break;
            case ApplicationFacade.HIDE_BIG_PICTURE:
               trace("Hide big picture.");
               hideBigPicture();
               break;
            case ApplicationFacade.CHANGE_SCENE_SIZE:
               trace("Change scene size.");
               app.selectedMapSize = int(param1.getBody());
               if(showingBigPicture)
               {
                  showBigPicture();
               }
               break;
            case ApplicationFacade.CHANGE_SCENE_BACKGROUND:
               trace("Change scene background.");
               app.mapBackgroundsList.selectedItem = param1.getBody();
               break;
            case ApplicationFacade.CHANGE_SCENE_GOAL:
               trace("Change scene goal.");
               _loc2_ = int(param1.getBody());
               if(_loc2_ == 0)
               {
                  app.arriveGoalRadioButton.selected = true;
               }
               else if(_loc2_ == 1)
               {
                  app.collectGoalRadioButton.selected = true;
               }
               else if(_loc2_ == 2)
               {
                  app.destroyGoalRadioButton.selected = true;
               }
               else if(_loc2_ == 3)
               {
                  app.collectDestroyGoalRadioButton.selected = true;
               }
               break;
            case ApplicationFacade.FLIPPER_TOOL:
               trace("Flipper tool.");
               app.tool = FunkeysGamekitApp.FLIPPER;
               break;
            case ApplicationFacade.GRABBER_TOOL:
               trace("Grabber tool.");
               app.tool = FunkeysGamekitApp.GRABBER;
               break;
            case ApplicationFacade.ERASER_TOOL:
               trace("Eraser tool.");
               app.tool = FunkeysGamekitApp.ERASER;
               break;
            case ApplicationFacade.GAME_OVER_WIN:
               doGameOver();
               app.playSfx(app.sfxWinMusic,0,app.musicVolume);
               break;
            case ApplicationFacade.GAME_OVER_LOSE:
               app.playSfx(app.sfxLoseMusic,0,app.musicVolume);
               break;
            case ApplicationFacade.GRAB_THUMBNAIL:
               grabThumbnail();
               break;
            case ApplicationFacade.FUNKEY_CHANGED:
               updateFunkey(FunkeyDetailsVO(param1.getBody()).funkeyId);
         }
      }
      
      private function startGameOverMovie(param1:MovieClipAsset) : void
      {
         var _loc2_:Loader = param1.getChildAt(0) as Loader;
         if(_loc2_.content)
         {
            currentGameOverSequence = new GameOverSequence(_loc2_.content as MovieClip);
            currentGameOverSequence.play(app.gameWindow.gameEngine);
         }
         else
         {
            app.callLater(startGameOverMovie,[param1]);
         }
      }
      
      private function assignSounds() : void
      {
         var _loc1_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         app.sfxButtonClick = _loc1_.game.resourceLibrary.getSoundResourceById("ui-button-click");
         app.sfxGameObjectAdded = _loc1_.game.resourceLibrary.getSoundResourceById("ui-game-object-added");
         app.sfxGameObjectRemoved = _loc1_.game.resourceLibrary.getSoundResourceById("ui-game-object-removed");
         app.sfxGameObjectFlipped = _loc1_.game.resourceLibrary.getSoundResourceById("ui-game-object-flipped");
         app.sfxBuildMusic = _loc1_.game.resourceLibrary.getSoundResourceById("ui-build-music");
         app.sfxWinMusic = _loc1_.game.resourceLibrary.getSoundResourceById("ui-win-music");
         app.sfxLoseMusic = _loc1_.game.resourceLibrary.getSoundResourceById("ui-lose-music");
         var _loc2_:FunkeysProxy = facade.retrieveProxy(FunkeysProxy.NAME) as FunkeysProxy;
         app.gameWindow.gameEngine.sceneManager.sfxVolume = app.sfxVolume = _loc2_.getSoundFxLevel();
         app.gameWindow.gameEngine.sceneManager.musicVolume = app.musicVolume = _loc2_.getMusicLevel();
      }
      
      private function revealApp() : void
      {
         setTimeout(doRevealApp,5000);
      }
      
      private function grabThumbnail() : void
      {
         var _loc1_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         _loc1_.thumbnail = app.grabThumbnail();
      }
      
      private function doRevealApp() : void
      {
         app.viewStack.selectedChild = app.mainApp;
         app.continueSfx(app.sfxBuildMusic,int.MAX_VALUE,app.musicVolume);
      }
      
      private function doGameOver() : void
      {
         if(currentGameOverSequence)
         {
            currentGameOverSequence.reset();
         }
         var _loc1_:Class = app.gameWindow.getStyle("gameOverWinMovie") as Class;
         var _loc2_:MovieClipAsset = new _loc1_() as MovieClipAsset;
         app.callLater(startGameOverMovie,[_loc2_]);
      }
      
      private function assignGamekitToView() : void
      {
         var _loc1_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         SpriteThumbnail.resourceLibrary = _loc1_.game.resourceLibrary;
         SpriteThumbCursor.resourceLibrary = _loc1_.game.resourceLibrary;
         app.sceneSizes = _loc1_.sceneSizes;
         app.mapBackgroundsList.dataProvider = _loc1_.backgrounds;
         app.obstaclesList.dataProvider = _loc1_.obstacles;
         app.objectsList.dataProvider = _loc1_.objects;
         app.hazardsList.dataProvider = _loc1_.hazards;
         app.collectablesList.dataProvider = _loc1_.collectables;
         app.gameWindow.game = _loc1_.game;
         assignSounds();
         app.textSaveName.text = _loc1_.game.title;
         app.textSaveName.enabled = !_loc1_.isBasedOnAGame;
      }
      
      private function updateFunkey(param1:String) : void
      {
         var _loc2_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         var _loc3_:Resource = _loc2_.getFunkeyResource(param1);
         app.funkeyList.dataProvider = new ArrayCollection([_loc3_]);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [StartupMonitorProxy.LOADING_PROGRESS,StartupMonitorProxy.LOADING_COMPLETE,StartupMonitorProxy.LOADING_FINISHED_INCOMPLETE,ApplicationFacade.GAMEKIT_LOADING,ApplicationFacade.GAMEKIT_LOADED,ApplicationFacade.GAMEKIT_LOAD_FAILED,ApplicationFacade.FREEZE_SCENE,ApplicationFacade.PAUSE_SCENE,ApplicationFacade.RESET_SCENE,ApplicationFacade.RESTART_SCENE,ApplicationFacade.SHOW_MAP_PAGE,ApplicationFacade.SHOW_GOAL_PAGE,ApplicationFacade.SHOW_BUILD_PAGE,ApplicationFacade.SHOW_TEST_PAGE,ApplicationFacade.SHOW_SAVE_PAGE,ApplicationFacade.SHOW_BIG_PICTURE,ApplicationFacade.HIDE_BIG_PICTURE,ApplicationFacade.CHANGE_SCENE_SIZE,ApplicationFacade.CHANGE_SCENE_BACKGROUND,ApplicationFacade.CHANGE_SCENE_GOAL,ApplicationFacade.ERASER_TOOL,ApplicationFacade.GRABBER_TOOL,ApplicationFacade.FLIPPER_TOOL,ApplicationFacade.GAME_OVER_WIN,ApplicationFacade.GAME_OVER_LOSE,ApplicationFacade.GRAB_THUMBNAIL,ApplicationFacade.FUNKEY_CHANGED];
      }
      
      private function hideBigPicture() : void
      {
         app.gameWindow.gameEngine.viewZoom = 1;
         app.gameWindow.focusOnPlayer();
         showingBigPicture = false;
         app.gameWindow.panningEnabled = true;
      }
      
      private function showBigPicture() : void
      {
         var _loc6_:Number = NaN;
         var _loc1_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         app.gameWindow.gameEngine.followViewInstance = false;
         var _loc2_:Number = _loc1_.scene.width;
         var _loc3_:Number = _loc1_.scene.height;
         var _loc4_:Number = _loc1_.game.width;
         var _loc5_:Number = _loc1_.game.height;
         if(_loc2_ > _loc3_)
         {
            _loc6_ = _loc4_ / _loc2_;
         }
         else
         {
            _loc6_ = _loc5_ / _loc3_;
         }
         var _loc7_:Point = new Point(_loc2_ / 2,_loc3_ / 2);
         var _loc8_:GTween = new GTween(app.gameWindow.gameEngine,1,{"viewZoom":_loc6_});
         var _loc9_:GTween = new GTween(app.gameWindow.gameEngine.viewCenterPoint,1,{"x":_loc7_.x});
         var _loc10_:GTween = new GTween(app.gameWindow.gameEngine.viewCenterPoint,1,{"y":_loc7_.y});
         _loc8_.play();
         _loc9_.play();
         _loc10_.play();
         showingBigPicture = true;
         app.gameWindow.panningEnabled = false;
      }
   }
}

