class CVersion extends MovieClip
{
   var _mc;
   var label_list;
   var root;
   function CVersion()
   {
      super();
   }
   function init(Void)
   {
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      this.label_list.addEventListener("keyUp",mx.utils.Delegate.create(this,this.onMainKeyUp));
   }
   function onMainKeyUp(evt)
   {
      var _loc0_;
      if((_loc0_ = evt.code) === 86)
      {
         if(evt.shiftKey && evt.ctrlKey)
         {
            this.showVersion();
         }
      }
   }
   function showVersion(Void)
   {
      if(this._mc != null || this.root.DataMng.getParams("debug") != "1")
      {
         this.hideVersion();
         return undefined;
      }
      this._mc = this.createEmptyMovieClip("_mc",1);
      this._mc.txt_arr = [this.getNewTextField(this._mc,"build",String(utils.storages.CStaticStorage.getData("VERSION_BUILD")))];
      this._mc.txt_arr.push(this.getNewTextField(this._mc,"exe",String(utils.storages.CStaticStorage.getData("VERSION_EXE"))));
      this._mc.onPress = function()
      {
         this._parent.hideVersion();
      };
      var i = 0;
      while(i < this.root.screenMng_mc.screen_array.length)
      {
         var screen_mc = this.root.screenMng_mc.screen_array[i];
         this.addNewVersion(this._mc,screen_mc);
         i++;
      }
      var frame_mc = this._mc.createEmptyMovieClip("_btn",1);
      var last_txt = this._mc.txt_arr[this._mc.txt_arr.length - 1];
      var w = 190;
      var h = last_txt._y + last_txt._height + 3;
      with(frame_mc)
      {
         lineStyle(1,16777215,100);
         beginFill(0,50);
         moveTo(0,0);
         lineTo(w,0);
         lineTo(w,h);
         lineTo(0,h);
         lineTo(0,0);
         endFill();
      }
   }
   function addNewVersion(__mc, __screen_mc)
   {
      var _loc3_ = __screen_mc.container.container.VERSION;
      var _loc4_ = __screen_mc.container.container.VERSION_XML;
      switch(__screen_mc.type)
      {
         case "crib":
            __mc.txt_arr.push(this.getNewTextField(__mc,"crib.rdf",_loc3_));
            __mc.txt_arr.push(this.getNewTextField(__mc,"crib.as",_loc4_));
            break;
         case "zone":
            __mc.txt_arr.push(this.getNewTextField(__mc,"zone.rdf",_loc3_));
            __mc.txt_arr.push(this.getNewTextField(__mc,"zone.as",_loc4_));
            break;
         case "game_room":
            __mc.txt_arr.push(this.getNewTextField(__mc,"gameRoom.as",_loc3_));
            break;
         case "game":
            __mc.txt_arr.push(this.getNewTextField(__mc,"game.as",_loc3_));
            break;
         case "store":
            __mc.txt_arr.push(this.getNewTextField(__mc,"store.as",_loc3_));
            break;
         case "library":
            __mc.txt_arr.push(this.getNewTextField(__mc,"library.as",_loc3_));
            break;
         case "station":
            __mc.txt_arr.push(this.getNewTextField(__mc,"station.as",_loc3_));
         default:
            return;
      }
   }
   function getNewTextField(__mc, __name, __str)
   {
      var _loc7_ = __mc.txt_arr.length != null ? __mc.txt_arr.length + 5 : 5;
      var _loc3_ = __mc.txt_arr[__mc.txt_arr.length - 1];
      var _loc5_ = 5;
      var _loc6_ = _loc3_ != null ? _loc3_._y + _loc3_._height : 5;
      var _loc1_ = new TextFormat();
      _loc1_.bold = true;
      _loc1_.font = "Arial";
      _loc1_.size = 12;
      _loc1_.color = 16777215;
      var _loc4_ = __mc.createTextField(__name,_loc7_,_loc5_,_loc6_,180,18);
      _loc4_.text = __name + "          " + __str;
      _loc4_.setTextFormat(_loc1_);
      return _loc4_;
   }
   function hideVersion(Void)
   {
      this._mc.removeMovieClip();
      this._mc = null;
   }
}
