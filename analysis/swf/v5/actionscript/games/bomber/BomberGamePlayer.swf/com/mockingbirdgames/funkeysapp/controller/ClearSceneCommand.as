package com.mockingbirdgames.funkeysapp.controller
{
   import com.mockingbirdgames.funkeysapp.ApplicationFacade;
   import com.mockingbirdgames.funkeysapp.model.GamekitProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClearSceneCommand extends SimpleCommand
   {
      
      public static const PLAYER_START_X:Number = 100;
      
      public static const PLAYER_START_Y:Number = 100;
      
      public function ClearSceneCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         _loc2_.scene.instances.removeAll();
         if(_loc2_.player)
         {
            _loc2_.stampInstance(_loc2_.player,PLAYER_START_X,_loc2_.scene.height - PLAYER_START_Y);
         }
         if(_loc2_.finishLine)
         {
            _loc2_.stampInstance(_loc2_.finishLine,_loc2_.scene.width - PLAYER_START_X,PLAYER_START_Y);
         }
         sendNotification(ApplicationFacade.RESET_SCENE);
      }
   }
}

