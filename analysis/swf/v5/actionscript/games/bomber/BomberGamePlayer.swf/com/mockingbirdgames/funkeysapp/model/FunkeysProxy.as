package com.mockingbirdgames.funkeysapp.model
{
   import com.mockingbirdgames.document.GameDocument;
   import com.mockingbirdgames.document.SceneDocument;
   import com.mockingbirdgames.funkeysapp.ApplicationFacade;
   import com.mockingbirdgames.funkeysapp.model.vo.FunkeyDetailsVO;
   import com.mockingbirdgames.funkeysapp.model.vo.LoadedGameVO;
   import com.mockingbirdgames.funkeysapp.model.vo.SettingsVO;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FunkeysProxy extends Proxy
   {
      
      public static const NAME:String = "FunkeysProxy";
      
      public function FunkeysProxy(param1:Object)
      {
         super(NAME,param1);
         funkeysShell.setFunkeyChangedCallback(onFunkeyChanged);
         funkeysShell.setPauseGameCallback(onPauseGame);
      }
      
      public function getSettings() : SettingsVO
      {
         var _loc1_:XML = funkeysShell.getSettings();
         var _loc2_:SettingsVO = new SettingsVO();
         _loc2_.assetsBaseUrl = _loc1_.assets;
         _loc2_.gameXml = _loc1_.game[0] as XML;
         return _loc2_;
      }
      
      public function getSoundFxLevel() : Number
      {
         var _loc1_:Object = funkeysShell.getSoundFXLevel();
         trace("Sfx Level:",_loc1_);
         return Number(_loc1_) / 100;
      }
      
      public function getConnectedFunkey() : FunkeyDetailsVO
      {
         var _loc1_:Object = funkeysShell.getConnectedFunkey();
         return new FunkeyDetailsVO(_loc1_.funkeyID,_loc1_.familiarID,_loc1_.jammerID);
      }
      
      public function startGame() : void
      {
         funkeysShell.startGame();
      }
      
      private function onFunkeyChanged() : void
      {
         facade.sendNotification(ApplicationFacade.FUNKEY_CHANGED,getConnectedFunkey());
      }
      
      public function getMusicLevel() : Number
      {
         var _loc1_:Object = funkeysShell.getMusicLevel();
         trace("Music level:",_loc1_);
         return Number(_loc1_) / 100;
      }
      
      public function loadGame() : LoadedGameVO
      {
         var _loc1_:Object = funkeysShell.loadGame();
         return new LoadedGameVO(_loc1_.mode,_loc1_.xml);
      }
      
      private function onPauseGame() : void
      {
         facade.sendNotification(ApplicationFacade.PAUSE_SCENE);
      }
      
      public function finishGame(param1:Boolean = false, param2:uint = 0, param3:Boolean = false) : void
      {
         funkeysShell.finishGame(param1,param2,param3);
      }
      
      private function get funkeysShell() : Object
      {
         var _loc1_:Object = DisplayObject(data).parent.parent;
         if(_loc1_ is Loader)
         {
            _loc1_ = DisplayObject(_loc1_).parent;
         }
         return _loc1_;
      }
      
      public function saveGame(param1:GameDocument, param2:BitmapData = null, param3:int = 0) : void
      {
         var _loc4_:SceneDocument = param1.scenes.getItemAt(0) as SceneDocument;
         _loc4_.title = param1.title;
         var _loc5_:XML = <scene/>;
         _loc4_.writeToXml(_loc5_);
         funkeysShell.saveGame(param1.title,_loc5_,param2,param3);
      }
   }
}

