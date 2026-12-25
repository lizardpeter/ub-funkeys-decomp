var _smcStage = this;
trace("width = " + Stage.width);
trace("_smcStage._url = " + _smcStage._url);
var aURL = new Array();
var sMyURL = "";
aURL = _smcStage._url.split("/");
var count = 0;
while(count < aURL.length - 1)
{
   sMyURL += aURL[count] + "/";
   count++;
}
this._lockroot = true;
_global.baseURL = sMyURL;
var strBaseURL = sMyURL;
trace("baseURL = " + baseURL);
