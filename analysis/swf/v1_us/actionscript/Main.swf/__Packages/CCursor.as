class CCursor extends MovieClip
{
   var container_mc;
   var cursor_cls;
   var nDepth;
   var onEnterFrame;
   var onMouseMove;
   var owner;
   var sFrame = "standart";
   var isActive = false;
   function CCursor()
   {
      super();
      Button.prototype.cursor_cls = this;
      Button.prototype.onRollOver = function()
      {
         if(this.useHandCursor == true)
         {
            this.cursor_cls.setCursor("active");
         }
      };
      Button.prototype.onDragOver = function()
      {
         if(this.useHandCursor == true)
         {
            this.cursor_cls.setCursor("active");
         }
      };
      Button.prototype.onRollOut = function()
      {
         if(this.useHandCursor == true)
         {
            this.cursor_cls.setCursor("passive");
         }
      };
      Button.prototype.onDragOut = function()
      {
         if(this.useHandCursor == true)
         {
            this.cursor_cls.setCursor("passive");
         }
      };
      Button.prototype.onPress = function()
      {
         if(this.useHandCursor == true)
         {
            this.cursor_cls.setCursor("passive");
         }
      };
   }
   function init(__owner, __depth)
   {
      this.owner = __owner;
      if(__depth != null)
      {
         this.nDepth = __depth;
         this.swapDepths(this.nDepth);
      }
      this.container_mc = this.createEmptyMovieClip("container_mc",this.getNextHighestDepth());
      this.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() == this.container_mc.getBytesTotal())
         {
            _global.setTimeout(this,"setCursor",67,this.sFrame);
            _global.setTimeout(this,"setActive",100,this.isActive);
            this.onEnterFrame = null;
         }
      };
      this.container_mc.loadMovie(utils.storages.CStaticStorage.getData("PATH_MISC","") + "cursor.swf");
   }
   function setCursor(__name)
   {
      if(__name == null || __name == "")
      {
         return undefined;
      }
      this.sFrame = __name;
      this.container_mc.gotoAndStop(this.sFrame);
   }
   function getCursor(Void)
   {
      return this.sFrame;
   }
   function setActive(__flag)
   {
      if(__flag != null)
      {
         this.isActive = __flag;
         if(this.isActive == true)
         {
            Mouse.hide();
            this._x = this.owner._xmouse;
            this._y = this.owner._ymouse;
            this.container_mc._visible = true;
            this.onMouseMove = function()
            {
               this._x = this.owner._xmouse;
               this._y = this.owner._ymouse;
            };
         }
         else
         {
            this.onMouseMove = null;
            this.container_mc._visible = false;
            Mouse.show();
         }
      }
   }
   function getActive(Void)
   {
      return this.isActive;
   }
}
