package com.mockingbirdgames.funkeysapp.controller
{
   import com.mockingbirdgames.funkeysapp.ApplicationFacade;
   import com.mockingbirdgames.funkeysapp.model.FunkeysProxy;
   import com.mockingbirdgames.funkeysapp.model.GamekitProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SaveGameCommand extends SimpleCommand
   {
      
      public function SaveGameCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GamekitProxy = facade.retrieveProxy(GamekitProxy.NAME) as GamekitProxy;
         _loc2_.game.title = param1.getBody() as String;
         if(!_loc2_.game.title)
         {
            _loc2_.game.title = "Untitled";
         }
         if(!_loc2_.thumbnail)
         {
            sendNotification(ApplicationFacade.GRAB_THUMBNAIL);
         }
         var _loc3_:FunkeysProxy = facade.retrieveProxy(FunkeysProxy.NAME) as FunkeysProxy;
         _loc3_.saveGame(_loc2_.game,_loc2_.thumbnail,_loc2_.numChanges);
      }
   }
}

