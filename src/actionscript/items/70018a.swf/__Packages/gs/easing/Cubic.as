class gs.easing.Cubic
{
   function Cubic()
   {
   }
   static function easeIn(t, b, c, d) /*: 5 1 4 3 2 */
   {
      return c * (t /= d) * t * t + b;
   }
   static function easeOut(t, b, c, d) /*: 5 1 4 3 2 */
   {
      return c * ((t = t / d - 1) * t * t + 1) + b;
   }
   static function easeInOut(t, b, c, d) /*: 5 1 3 2 4 */
   {
      if((t /= d / 2) < 1)
      {
         return c / 2 * t * t * t + b;
      }
      return c / 2 * ((t -= 2) * t * t + 2) + b;
   }
}
