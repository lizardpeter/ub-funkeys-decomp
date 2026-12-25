package
{
   import flash.display.Sprite;
   import mx.binding.IWatcherSetupUtil;
   import mx.binding.PropertyWatcher;
   import mx.core.IFlexModuleFactory;
   
   public class _FunkeysGamePlayerWatcherSetupUtil extends Sprite implements IWatcherSetupUtil
   {
      
      public function _FunkeysGamePlayerWatcherSetupUtil()
      {
         super();
      }
      
      public static function init(param1:IFlexModuleFactory) : void
      {
         FunkeysGamePlayer.watcherSetupUtil = new _FunkeysGamePlayerWatcherSetupUtil();
      }
      
      public function setup(param1:Object, param2:Function, param3:Array, param4:Array) : void
      {
         param4[1] = new PropertyWatcher("fadeOut",{"propertyChange":true},[param3[4],param3[1]],param2);
         param4[2] = new PropertyWatcher("gameWindow",{"propertyChange":true},[param3[5]],param2);
         param4[0] = new PropertyWatcher("fadeIn",{"propertyChange":true},[param3[3],param3[0]],param2);
         param4[1].updateParent(param1);
         param4[2].updateParent(param1);
         param4[0].updateParent(param1);
      }
   }
}

