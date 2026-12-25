package com.mockingbirdgames.funkeysapp.controller
{
   import com.mockingbirdgames.funkeysapp.model.FunkeysProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QuitGameCommand extends SimpleCommand
   {
      
      public function QuitGameCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:FunkeysProxy = facade.retrieveProxy(FunkeysProxy.NAME) as FunkeysProxy;
         _loc2_.finishGame(false,0,false);
      }
   }
}

