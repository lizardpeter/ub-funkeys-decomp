package com.mockingbirdgames.funkeysapp.controller
{
   import com.mockingbirdgames.document.BackgroundResource;
   import com.mockingbirdgames.document.Layer;
   import com.mockingbirdgames.funkeysapp.model.GamekitProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChangeSceneBackgroundCommand extends SimpleCommand
   {
      
      public function ChangeSceneBackgroundCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         var _loc3_:BackgroundResource = param1.getBody() as BackgroundResource;
         var _loc4_:Layer = _loc2_.scene.getLayerById(GamekitProxy.BACKGROUND_LAYER_ID);
         _loc4_.backgroundResourceId = _loc3_ ? _loc3_.id : "";
         ++_loc2_.numChanges;
      }
   }
}

