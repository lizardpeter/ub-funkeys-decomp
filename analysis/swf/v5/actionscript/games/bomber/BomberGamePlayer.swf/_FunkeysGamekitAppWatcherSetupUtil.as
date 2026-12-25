package
{
   import flash.display.Sprite;
   import mx.binding.IWatcherSetupUtil;
   import mx.binding.PropertyWatcher;
   import mx.binding.RepeaterItemWatcher;
   import mx.core.IFlexModuleFactory;
   
   public class _FunkeysGamekitAppWatcherSetupUtil extends Sprite implements IWatcherSetupUtil
   {
      
      public function _FunkeysGamekitAppWatcherSetupUtil()
      {
         super();
      }
      
      public static function init(param1:IFlexModuleFactory) : void
      {
         FunkeysGamekitApp.watcherSetupUtil = new _FunkeysGamekitAppWatcherSetupUtil();
      }
      
      public function setup(param1:Object, param2:Function, param3:Array, param4:Array) : void
      {
         param4[1] = new PropertyWatcher("fadeOut",{"propertyChange":true},[param3[4],param3[1]],param2);
         param4[9] = new PropertyWatcher("gameWindow",{"propertyChange":true},[param3[17],param3[15],param3[9],param3[8],param3[11],param3[16],param3[18],param3[10],param3[12]],param2);
         param4[17] = new PropertyWatcher("goalsEnabled",{"propertyChange":true},[param3[15],param3[16],param3[18]],null);
         param4[10] = new PropertyWatcher("gameScaleX",{"gameScaleChanged":true},[param3[9],param3[8],param3[11],param3[10],param3[12]],null);
         param4[18] = new PropertyWatcher("helpLine",{"propertyChange":true},[param3[19]],param2);
         param4[19] = new PropertyWatcher("text",{
            "textChanged":true,
            "change":false
         },[param3[19]],null);
         param4[11] = new PropertyWatcher("latestThumb",{"propertyChange":true},[param3[13]],param2);
         param4[15] = new PropertyWatcher("tool",{"propertyChange":true},[param3[15],param3[16]],param2);
         param4[0] = new PropertyWatcher("fadeIn",{"propertyChange":true},[param3[3],param3[0]],param2);
         param4[5] = new PropertyWatcher("mapSizesRepeater",{"propertyChange":true},[param3[6],param3[7]],param2);
         param4[6] = new PropertyWatcher("dataProvider",{"collectionChange":true},[param3[6],param3[7]],null);
         param4[7] = new RepeaterItemWatcher(param4[6]);
         param4[8] = new PropertyWatcher("id",{"propertyChange":true},[param3[6]],null);
         param4[2] = new PropertyWatcher("sceneSizes",{"propertyChange":true},[param3[5]],param2);
         param4[12] = new PropertyWatcher("textSaveName",{"propertyChange":true},[param3[14]],param2);
         param4[13] = new PropertyWatcher("text",{
            "textChanged":true,
            "change":false
         },[param3[14]],null);
         param4[1].updateParent(param1);
         param4[9].updateParent(param1);
         param4[9].addChild(param4[17]);
         param4[9].addChild(param4[10]);
         param4[18].updateParent(param1);
         param4[18].addChild(param4[19]);
         param4[11].updateParent(param1);
         param4[15].updateParent(param1);
         param4[0].updateParent(param1);
         param4[5].updateParent(param1);
         param4[5].addChild(param4[6]);
         param4[6].addChild(param4[7]);
         param4[7].addChild(param4[8]);
         param4[2].updateParent(param1);
         param4[12].updateParent(param1);
         param4[12].addChild(param4[13]);
      }
   }
}

