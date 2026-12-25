package com.mockingbirdgames.funkeysapp.controller
{
   import com.mockingbirdgames.funkeysapp.model.FunkeysProxy;
   import com.mockingbirdgames.funkeysapp.model.GamekitProxy;
   import com.mockingbirdgames.funkeysapp.view.ApplicationMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import org.puremvc.as3.utilities.startupmanager.interfaces.IStartupProxy;
   import org.puremvc.as3.utilities.startupmanager.model.StartupMonitorProxy;
   import org.puremvc.as3.utilities.startupmanager.model.StartupResourceProxy;
   
   public class AppStartupCommand extends SimpleCommand
   {
      
      private var monitor:StartupMonitorProxy;
      
      public function AppStartupCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         facade.registerMediator(new ApplicationMediator(param1.getBody()));
         facade.registerProxy(new StartupMonitorProxy());
         monitor = facade.retrieveProxy(StartupMonitorProxy.NAME) as StartupMonitorProxy;
         var _loc2_:IStartupProxy = new GamekitProxy();
         facade.registerProxy(_loc2_);
         facade.registerProxy(new FunkeysProxy(param1.getBody()));
         var _loc3_:StartupResourceProxy = new StartupResourceProxy(GamekitProxy.SRNAME,_loc2_);
         facade.registerProxy(_loc3_);
         monitor.addResource(_loc3_);
         monitor.loadResources();
      }
   }
}

