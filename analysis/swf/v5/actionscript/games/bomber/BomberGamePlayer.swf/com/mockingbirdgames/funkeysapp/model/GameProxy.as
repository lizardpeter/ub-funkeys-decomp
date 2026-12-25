package com.mockingbirdgames.funkeysapp.model
{
   import com.mockingbirdgames.document.GameDocument;
   import com.mockingbirdgames.document.SceneDocument;
   import com.mockingbirdgames.engine.AssetService;
   import com.mockingbirdgames.funkeysapp.PlayerFacade;
   import com.mockingbirdgames.funkeysapp.model.vo.LoadedGameVO;
   import com.mockingbirdgames.funkeysapp.model.vo.SettingsVO;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IStartupProxy;
   
   public class GameProxy extends Proxy implements IStartupProxy
   {
      
      public static const NAME:String = "GameProxy";
      
      public static const SRNAME:String = "GameSRProxy";
      
      public var game:GameDocument;
      
      public var scene:SceneDocument;
      
      public function GameProxy()
      {
         super(NAME);
      }
      
      public function load() : void
      {
         sendNotification(PlayerFacade.GAME_LOADING);
         var _loc1_:FunkeysProxy = facade.retrieveProxy(FunkeysProxy.NAME) as FunkeysProxy;
         var _loc2_:SettingsVO = _loc1_.getSettings();
         AssetService.instance.baseUrl = _loc2_.assetsBaseUrl;
         var _loc3_:GameDocument = new GameDocument();
         _loc3_.readFromXml(_loc2_.gameXml);
         var _loc4_:LoadedGameVO = _loc1_.loadGame();
         var _loc5_:SceneDocument = new SceneDocument();
         _loc5_.readFromXml(_loc4_.xml);
         _loc3_.scenes.addItemAt(_loc5_,0);
         this.game = _loc3_;
         this.scene = _loc3_.scenes[0];
         this.scene.winMessage = "";
         sendNotification(PlayerFacade.GAME_LOADED,NAME);
      }
   }
}

