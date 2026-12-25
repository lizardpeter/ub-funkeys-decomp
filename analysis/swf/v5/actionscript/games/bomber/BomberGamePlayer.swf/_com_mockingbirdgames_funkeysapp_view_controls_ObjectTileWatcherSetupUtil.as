package
{
   import com.mockingbirdgames.funkeysapp.view.controls.ObjectTile;
   import flash.display.Sprite;
   import mx.binding.IWatcherSetupUtil;
   import mx.binding.PropertyWatcher;
   import mx.core.IFlexModuleFactory;
   
   public class _com_mockingbirdgames_funkeysapp_view_controls_ObjectTileWatcherSetupUtil extends Sprite implements IWatcherSetupUtil
   {
      
      public function _com_mockingbirdgames_funkeysapp_view_controls_ObjectTileWatcherSetupUtil()
      {
         super();
      }
      
      public static function init(param1:IFlexModuleFactory) : void
      {
         ObjectTile.watcherSetupUtil = new _com_mockingbirdgames_funkeysapp_view_controls_ObjectTileWatcherSetupUtil();
      }
      
      public function setup(param1:Object, param2:Function, param3:Array, param4:Array) : void
      {
         param4[0] = new PropertyWatcher("data",{"dataChange":true},[param3[0]],param2);
         param4[0].updateParent(param1);
      }
   }
}

