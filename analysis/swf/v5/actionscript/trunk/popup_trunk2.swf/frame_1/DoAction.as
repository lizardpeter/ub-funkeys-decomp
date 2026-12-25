function openPage(page)
{
   CLogger.trace("openPage:: " + page);
   if(page == null || page == "")
   {
      return undefined;
   }
   container_mc.content_mc.removeMovieClip();
   container_mc.attachMovie(page,"content_mc",1);
   var _loc2_ = 0;
   while(_loc2_ < 6)
   {
      this["page" + _loc2_ + "_mc"]._btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnPage,_loc2_);
      _loc2_ = _loc2_ + 1;
   }
   pagePrev_btn.onRelease = utils.delegate.DelegateX.create(this,clickOnPagePrev);
   pageNext_btn.onRelease = utils.delegate.DelegateX.create(this,clickOnPageNext);
   if(aTransDP.length > 0)
   {
      onListUpdate();
   }
}
function clickOnPage(n)
{
   CLogger.trace("clickOnPage:: index=" + n);
   showPage(nShowFrom + n);
}
function clickOnPagePrev(Void)
{
   CLogger.trace("clickOnPagePrev:: " + nCurrPage);
   sfxClick.playSound(1);
   if(nCurrPage > 0)
   {
      showPage(nCurrPage - 1);
   }
}
function clickOnPageNext(Void)
{
   CLogger.trace("clickOnPageNext:: " + nCurrPage);
   sfxClick.playSound(1);
   if(nCurrPage < nTotalPages - 1)
   {
      showPage(nCurrPage + 1);
   }
}
function showPage(n)
{
   CLogger.trace("showPage:: " + n);
   aDP.removeAll();
   nCurrPage = n;
   var _loc5_ = nPerPage * nCurrPage;
   var _loc4_ = nPerPage * (nCurrPage + 1);
   CLogger.trace("showPage:: from=" + _loc5_ + " to=" + _loc4_ + " len=" + aTransDP.length);
   var _loc2_ = _loc5_;
   while(_loc2_ < _loc4_)
   {
      if(_loc2_ >= nTotalCnt)
      {
         break;
      }
      if(aTransDP[_loc2_] == null)
      {
         this._parent._parent.code_mc.sendTransactionsRequest(aTransDP.length + 1,_loc4_);
         break;
      }
      aDP.addItem(aTransDP[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   pagePrev_btn._visible = nCurrPage > 0;
   pageNext_btn._visible = nCurrPage < nTotalPages - 1;
   nShowFrom = nCurrPage >= nShowFrom ? (nCurrPage <= nShowFrom + 4 ? nShowFrom : nShowFrom + 1) : nShowFrom - 1;
   _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < 5)
   {
      if(_loc2_ < nFirstPage || _loc2_ > nLastPage)
      {
         this["page" + _loc2_ + "_mc"]._visible = false;
         this["page" + _loc2_ + "_mc"]._txt.text = "";
      }
      else
      {
         this["page" + _loc2_ + "_mc"]._txt.textColor = nShowFrom + _loc2_ != nCurrPage ? 16777215 : 16776448;
         _loc3_ = nShowFrom + _loc2_ + 1;
         this["page" + _loc2_ + "_mc"]._txt.text = _loc3_ != nTotalPages ? _loc3_ + "," : _loc3_;
         this["page" + _loc2_ + "_mc"]._btn.enabled = true;
         this["page" + _loc2_ + "_mc"]._visible = true;
      }
      _loc2_ = _loc2_ + 1;
   }
}
function onDPUpdated(dp)
{
   CLogger.trace("onDPUpdated:: ");
   if(dp != null && dp == aTransDP)
   {
      onListUpdate();
   }
}
function onListUpdate(Void)
{
   CLogger.trace("trunk2.as::onListUpdate: " + nTotalCnt + "  " + this._parent._parent.code_mc._nTransCount);
   if(nTotalCnt == null || nTotalCnt != this._parent._parent.code_mc._nTransCount)
   {
      nCurrPage = 0;
   }
   nTotalCnt = this._parent._parent.code_mc._nTransCount;
   nPerPage = this._parent._parent.code_mc._nTransPerPage;
   nTotalPages = Math.ceil(nTotalCnt / nPerPage);
   if(nTotalPages < 6)
   {
      nFirstPage = 0;
      nLastPage = nTotalPages - 1;
   }
   else
   {
      nFirstPage = 0;
      nLastPage = 4;
   }
   showPage(nCurrPage);
}
function setLabelForMe(__btn, __txt)
{
   setDefaultFont(__txt);
   var _loc1_ = String(__btn).split(".");
   var _loc2_ = _loc1_[_loc1_.length - 1];
   if(aLabels[_loc2_] != null)
   {
      __txt.text = aLabels[_loc2_];
   }
}
function setDefaultFont(__txt)
{
   var _loc1_ = __txt.getTextFormat();
   _loc1_.font = "DefFont_b";
   __txt.setTextFormat(_loc1_);
   __txt.setNewTextFormat(_loc1_);
   __txt.embedFonts = true;
   false;
}
var nTotalCnt;
var nPerPage;
var nTotalPages;
var nFirstPage = 0;
var nLastPage = 4;
var nCurrPage = 0;
var nShowFrom = 0;
var sfxClick = this._parent._parent.code_mc._sfxClick;
var aLabels = new Array();
var aTransDP = this._parent._parent.code_mc._dpTransactions;
var aDP = new Array();
this.onEnterFrame = function()
{
   if(this.getBytesTotal() == this.getBytesLoaded() && this._width > 0)
   {
      this._parent._parent.code_mc.onPageLoaded(this);
      this.onListUpdate();
      this.onEnterFrame = null;
   }
};
setDefaultFont(this.title_txt);
this.title_txt.text = "TRANSACTION HISTORY";
setDefaultFont(this.header1_txt);
this.header1_txt.text = "ITEM";
setDefaultFont(this.header2_txt);
this.header2_txt.text = "PURCHASE DATE";
setDefaultFont(this.header3_txt);
this.header3_txt.text = "COST";
setDefaultFont(this.header4_txt);
this.header4_txt.text = "BALANCE";
openPage("page1");
