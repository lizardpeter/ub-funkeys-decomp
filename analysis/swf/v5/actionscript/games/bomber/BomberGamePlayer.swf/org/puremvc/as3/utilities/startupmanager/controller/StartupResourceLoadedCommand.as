package org.puremvc.as3.utilities.startupmanager.controller
{
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import org.puremvc.as3.utilities.startupmanager.model.StartupMonitorProxy;
   
   public class StartupResourceLoadedCommand extends SimpleCommand implements ICommand
   {
      
      public function StartupResourceLoadedCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         (facade.retrieveProxy(StartupMonitorProxy.NAME) as StartupMonitorProxy).resourceLoaded(param1.getBody() as String);
      }
   }
}

