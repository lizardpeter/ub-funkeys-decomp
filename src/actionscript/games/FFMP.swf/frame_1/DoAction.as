var _smcStage = this;
trace("width = " + Stage.width);
trace("_smcStage._url = " + _smcStage._url);
var aURL = new Array();
var sMyURL = "";
aURL = _smcStage._url.split("/");
for(var count = 0; count < aURL.length - 1; count++)
{
   sMyURL += aURL[count] + "/";
}
this._lockroot = true;
_global.baseURL = sMyURL;
var strBaseURL = sMyURL;
trace("baseURL = " + baseURL);
