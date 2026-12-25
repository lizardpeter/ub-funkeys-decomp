function initEvent() /*: 7 */
{
   var _loc2_ = this._parent._parent;
   _loc2_.addEventForNode({node: this._parent.node, owner: _loc2_, method: "activeObject", arg: [this._parent]});
}
stop();
setTimeout(this, "initEvent", 10000);
