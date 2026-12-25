package org.puremvc.as3.utilities.startupmanager.controller
{
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import org.puremvc.as3.utilities.startupmanager.model.StartupMonitorProxy;
   
   public class StartupResourceFailedCommand extends SimpleCommand implements ICommand
   {
      
      public function StartupResourceFailedCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = null;
         var _loc3_:Boolean = true;
         var _loc4_:FailureInfo = param1.getBody() as FailureInfo;
         if(_loc4_)
         {
            _loc2_ = _loc4_.proxyName;
            _loc3_ = _loc4_.allowRetry;
         }
         else
         {
            _loc2_ = param1.getBody() as String;
         }
         (facade.retrieveProxy(StartupMonitorProxy.NAME) as StartupMonitorProxy).resourceFailed(_loc2_,_loc3_);
      }
   }
}

