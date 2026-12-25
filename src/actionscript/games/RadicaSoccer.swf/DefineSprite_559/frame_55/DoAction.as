_root.doSave();
_root.doResolve();
_root.action = "resolve";
_root.moveInterval = setInterval(_root, "FonEnterFrame", _root.moveDuration);
stop();
