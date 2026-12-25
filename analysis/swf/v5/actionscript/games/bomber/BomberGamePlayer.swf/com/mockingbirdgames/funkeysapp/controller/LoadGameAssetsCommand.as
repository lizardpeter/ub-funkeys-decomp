package com.mockingbirdgames.funkeysapp.controller
{
   import com.mockingbirdgames.document.BackgroundResource;
   import com.mockingbirdgames.document.ResourceLibraryDocument;
   import com.mockingbirdgames.document.SpriteResource;
   import com.mockingbirdgames.funkeysapp.model.GameProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LoadGameAssetsCommand extends SimpleCommand
   {
      
      public function LoadGameAssetsCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:SpriteResource = null;
         var _loc5_:BackgroundResource = null;
         var _loc2_:GameProxy = facade.retrieveProxy(GameProxy.NAME) as GameProxy;
         var _loc3_:ResourceLibraryDocument = _loc2_.game.resourceLibrary;
         for each(_loc4_ in _loc3_.spriteResources)
         {
            _loc4_.loadAsset();
         }
         for each(_loc5_ in _loc3_.backgroundResources)
         {
            _loc5_.loadAsset();
         }
      }
   }
}

