class CHintHud
{
   var __hint;
   var __owner;
   var closeListener;
   var cursor_cls;
   var hideHint;
   var owner;
   var root;
   var showHint;
   static var __current;
   static var bShowHints;
   static var counter = 0;
   static var __mixingInited = false;
   function CHintHud(text, owner, stage)
   {
      this.__owner = owner;
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.__init();
      this.drawHint(text,stage);
   }
   static function init()
   {
      if(!__mixingInited)
      {
         __mixingInited = true;
         initMixing();
         bShowHints = true;
      }
   }
   function __init()
   {
      Stage.addListener(this);
      Mouse.addListener(this);
      var _loc0_;
      var _loc2_ = this.closeListener = {};
      _loc2_.owner = this;
      _loc2_.onMouseDown = _loc2_.onKeyDown = _loc2_.onKeyUp = function()
      {
         var _loc2_ = this.owner.__owner;
         if(_loc2_)
         {
            _loc2_.hideHint();
         }
         else
         {
            this.owner.close();
         }
      };
      Key.addListener(_loc2_);
      Mouse.addListener(_loc2_);
   }
   static function initMixing()
   {
      Button.prototype.showHint = MovieClip.prototype.showHint = function(text, s)
      {
         if(this.__hint)
         {
            this.hideHint();
         }
         this.__hint = new CHintHud(text,this,s);
      };
      Button.prototype.hideHint = MovieClip.prototype.hideHint = function()
      {
         this.__hint.close();
         delete this.__hint;
      };
      Button.prototype.addHint = MovieClip.prototype.addHint = function(t, s)
      {
         var _loc2_ = this;
         _loc2_.onRollOver = function()
         {
            if(this.cursor_cls != null)
            {
               this.cursor_cls.setCursor("active");
            }
            this.showHint(t,s);
         };
         _loc2_.onRollOut = function()
         {
            if(this.cursor_cls != null)
            {
               this.cursor_cls.setCursor("passive");
            }
         };
      };
      Button.prototype.delHint = MovieClip.prototype.delHint = function()
      {
         var _loc2_ = this;
         delete _loc2_.onRollOver;
         delete _loc2_.onRollOut;
      };
      _global.ASSetPropFlags(MovieClip.prototype,"showHint,hideHint,addHint",1);
      _global.ASSetPropFlags(Button.prototype,"showHint,hideHint,addHint",1);
      _global.ASSetPropFlags(Button,"showHint",1);
   }
   function drawHint(__text, __stage)
   {
      if(!bShowHints)
      {
         return undefined;
      }
      if(__current)
      {
         __current.__owner.hideHint();
      }
      __current = this;
      if(__stage != null)
      {
         __stage.showMessage(__text,3);
      }
      else
      {
         this.root.toolBar_mc.showMessage(__text,3);
      }
   }
   function close()
   {
      Stage.removeListener(this);
      Mouse.removeListener(this);
      Key.removeListener(this.closeListener);
      Mouse.removeListener(this.closeListener);
      this.root.toolBar_mc.showMessage("");
   }
}
