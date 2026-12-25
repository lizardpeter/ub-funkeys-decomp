class controls.popup.CBlueprintsPopUp extends MovieClip
{
   var change_sfx;
   var content_mc;
   var popUp_cl;
   var root;
   function CBlueprintsPopUp()
   {
      super();
      CLogger.trace("CBlueprintsPopUp::constructor: ");
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.popUp_cl = this.root.popupMng_mc;
      this.loadContent();
   }
   function loadContent(Void)
   {
      CLogger.trace("CBlueprintsPopUp::loadContent: ");
      this.content_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_MISC","")) + "blueprints_popup.swf");
   }
   function showWindow(Void)
   {
      CLogger.trace("CBlueprintsPopUp::showWindow ");
      this.initControls();
      this._visible = true;
   }
   function initControls(Void)
   {
      this.content_mc.close_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnClose);
      this.content_mc.prev_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnPrev);
      this.content_mc.next_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnNext);
      this.attachMovie("soundfx_mc","change_sfx",this.getNextHighestDepth());
      this.change_sfx.init("postcard_change");
   }
   function clickOnPrev(Void)
   {
      CLogger.trace("CBlueprintsPopUp::clickOnPrev ");
      Selection.setFocus(this.content_mc.prev_btn);
      this.change_sfx.playSound(1);
      if(this.content_mc.pictures_mc._currentframe == 1)
      {
         this.content_mc.pictures_mc.gotoAndStop(28);
      }
      else
      {
         this.content_mc.pictures_mc.prevFrame();
      }
   }
   function clickOnNext(Void)
   {
      CLogger.trace("CBlueprintsPopUp::clickOnNext ");
      Selection.setFocus(this.content_mc.next_btn);
      this.change_sfx.playSound(1);
      if(this.content_mc.pictures_mc._currentframe == 28)
      {
         this.content_mc.pictures_mc.gotoAndStop(1);
      }
      else
      {
         this.content_mc.pictures_mc.nextFrame();
      }
   }
   function clickOnClose(Void)
   {
      CLogger.trace("CBlueprintsPopUp::clickOnClose ");
      this.popUp_cl.playClickSFX();
      this.popUp_cl.closePopup(this);
   }
}
