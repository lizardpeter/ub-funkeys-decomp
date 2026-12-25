class org.as2lib.util.ArrayUtil extends org.as2lib.core.BasicClass
{
   function ArrayUtil(Void)
   {
      super();
   }
   static function clone(array)
   {
      return array.concat();
   }
   static function removeElement(array, element)
   {
      return removeAllOccurances(array,element);
   }
   static function removeAllOccurances(array, element)
   {
      var _loc1_ = array.length;
      var _loc3_ = false;
      while((_loc1_ = _loc1_ - 1) - -1)
      {
         if(array[_loc1_] === element)
         {
            _loc3_ = true;
            array.splice(_loc1_,1);
         }
      }
      return _loc3_;
   }
   static function removeLastOccurance(array, element)
   {
      var _loc1_ = array.length;
      while((_loc1_ = _loc1_ - 1) - -1)
      {
         if(array[_loc1_] === element)
         {
            array.splice(_loc1_,1);
            return true;
         }
      }
      return false;
   }
   static function removeFirstOccurance(array, element)
   {
      var _loc3_ = array.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc3_)
      {
         if(array[_loc1_] === element)
         {
            array.splice(_loc1_,1);
            return true;
         }
         _loc1_ -= -1;
      }
      return false;
   }
   static function contains(array, object)
   {
      for(var _loc3_ in array)
      {
         if(array[_loc3_] === object)
         {
            return true;
         }
      }
      return false;
   }
   static function indexOf(array, object)
   {
      var _loc1_ = array.length;
      while((_loc1_ = _loc1_ - 1) - -1)
      {
         if(array[_loc1_] === object)
         {
            return _loc1_;
         }
      }
      return -1;
   }
   static function toStack(array, order)
   {
      var _loc2_ = new org.as2lib.data.holder.stack.SimpleStack();
      var _loc3_ = array.length;
      var _loc1_;
      if(!order)
      {
         _loc1_ = _loc3_ - 1;
         while(_loc1_ >= 0)
         {
            _loc2_.push(array[_loc1_]);
            _loc1_ = _loc1_ - 1;
         }
      }
      else
      {
         _loc1_ = 0;
         while(_loc1_ < _loc3_)
         {
            _loc2_.push(array[_loc1_]);
            _loc1_ -= -1;
         }
      }
      return _loc2_;
   }
   static function shuffle(array)
   {
      var _loc4_ = array.length;
      var _loc3_;
      var _loc5_;
      var _loc1_ = _loc4_ - 1;
      while(_loc1_ >= 0)
      {
         _loc3_ = Math.floor(Math.random() * _loc4_);
         _loc5_ = array[_loc1_];
         array[_loc1_] = array[_loc3_];
         array[_loc3_] = _loc5_;
         _loc1_ = _loc1_ - 1;
      }
   }
   static function swap(array, i, j)
   {
      if(!array)
      {
         throw new org.as2lib.env.except.IllegalArgumentException("Array to swap content has to be available",this,arguments);
      }
      if(i > array.length - 1 || i < 0)
      {
         throw new org.as2lib.data.holder.NoSuchElementException("The first index " + i + " is not available within the array",this,arguments);
      }
      if(j > array.length - 1 || j < 0)
      {
         throw new org.as2lib.data.holder.NoSuchElementException("The second index " + j + " is not available within the array",this,arguments);
      }
      var tmp = array[i];
      array[i] = array[j];
      array[j] = tmp;
      return array;
   }
   static function isSame(array1, array2)
   {
      var _loc1_ = array1.length;
      if(_loc1_ != array2.length)
      {
         return false;
      }
      while((_loc1_ = _loc1_ - 1) - -1)
      {
         if(array1[_loc1_] !== array2[_loc1_])
         {
            return false;
         }
      }
      return true;
   }
}
