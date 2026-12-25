package com.mockingbirdgames.funkeysapp.controller
{
   import com.mockingbirdgames.document.BackgroundResource;
   import com.mockingbirdgames.document.ResourceLibraryDocument;
   import com.mockingbirdgames.document.SoundResource;
   import com.mockingbirdgames.document.SpriteResource;
   import com.mockingbirdgames.funkeysapp.model.GamekitProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LoadGamekitAssetsCommand extends SimpleCommand
   {
      
      public function LoadGamekitAssetsCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:SpriteResource = null;
         var _loc5_:BackgroundResource = null;
         var _loc6_:SoundResource = null;
         var _loc2_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         var _loc3_:ResourceLibraryDocument = _loc2_.game.resourceLibrary;
         for each(_loc4_ in _loc3_.spriteResources)
         {
            _loc4_.loadAsset();
         }
         for each(_loc5_ in _loc3_.backgroundResources)
         {
            _loc5_.loadAsset();
         }
         for each(_loc6_ in _loc3_.soundResources)
         {
            _loc6_.loadAsset();
         }
      }
   }
}

