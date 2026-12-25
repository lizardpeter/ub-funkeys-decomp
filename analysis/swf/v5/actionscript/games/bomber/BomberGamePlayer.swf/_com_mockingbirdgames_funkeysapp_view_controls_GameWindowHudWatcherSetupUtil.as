package
{
   import com.mockingbirdgames.funkeysapp.view.controls.GameWindowHud;
   import flash.display.Sprite;
   import mx.binding.IWatcherSetupUtil;
   import mx.core.IFlexModuleFactory;
   
   public class _com_mockingbirdgames_funkeysapp_view_controls_GameWindowHudWatcherSetupUtil extends Sprite implements IWatcherSetupUtil
   {
      
      public function _com_mockingbirdgames_funkeysapp_view_controls_GameWindowHudWatcherSetupUtil()
      {
         super();
      }
      
      public static function init(param1:IFlexModuleFactory) : void
      {
         GameWindowHud.watcherSetupUtil = new _com_mockingbirdgames_funkeysapp_view_controls_GameWindowHudWatcherSetupUtil();
      }
      
      public function setup(param1:Object, param2:Function, param3:Array, param4:Array) : void
      {
      }
   }
}

