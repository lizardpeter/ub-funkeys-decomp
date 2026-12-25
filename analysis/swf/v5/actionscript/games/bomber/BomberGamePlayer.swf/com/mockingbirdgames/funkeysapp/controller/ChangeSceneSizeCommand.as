package com.mockingbirdgames.funkeysapp.controller
{
   import com.mockingbirdgames.funkeysapp.ApplicationFacade;
   import com.mockingbirdgames.funkeysapp.model.GamekitProxy;
   import com.mockingbirdgames.funkeysapp.model.vo.SceneSizeVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChangeSceneSizeCommand extends SimpleCommand
   {
      
      public static const PLAYER_START_X:Number = 100;
      
      public static const PLAYER_START_Y:Number = 200;
      
      public function ChangeSceneSizeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         var _loc3_:SceneSizeVO = _loc2_.sceneSizes.getItemAt(int(param1.getBody())) as SceneSizeVO;
         _loc2_.scene.width = _loc3_.width;
         _loc2_.scene.height = _loc3_.height;
         sendNotification(ApplicationFacade.CLEAR_SCENE);
         ++_loc2_.numChanges;
      }
   }
}

