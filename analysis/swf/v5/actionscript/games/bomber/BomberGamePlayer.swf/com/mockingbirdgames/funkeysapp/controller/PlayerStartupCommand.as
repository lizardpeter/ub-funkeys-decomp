package com.mockingbirdgames.funkeysapp.controller
{
   import com.mockingbirdgames.funkeysapp.model.FunkeysProxy;
   import com.mockingbirdgames.funkeysapp.model.GameProxy;
   import com.mockingbirdgames.funkeysapp.view.PlayerMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IStartupProxy;
   import org.puremvc.as3.utilities.startupmanager.model.StartupMonitorProxy;
   import org.puremvc.as3.utilities.startupmanager.model.StartupResourceProxy;
   
   public class PlayerStartupCommand extends SimpleCommand
   {
      
      private var monitor:StartupMonitorProxy;
      
      public function PlayerStartupCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         facade.registerMediator(new PlayerMediator(param1.getBody()));
         facade.registerProxy(new StartupMonitorProxy());
         monitor = facade.retrieveProxy(StartupMonitorProxy.NAME) as StartupMonitorProxy;
         var _loc2_:IStartupProxy = new GameProxy();
         facade.registerProxy(_loc2_);
         facade.registerProxy(new FunkeysProxy(param1.getBody()));
         var _loc3_:StartupResourceProxy = new StartupResourceProxy(GameProxy.SRNAME,_loc2_);
         facade.registerProxy(_loc3_);
         monitor.addResource(_loc3_);
         monitor.loadResources();
      }
   }
}

