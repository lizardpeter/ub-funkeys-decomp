class gs.easing.Linear
{
   function Linear()
   {
   }
   static function easeNone(t, b, c, d) /*: 5 2 4 3 1 */
   {
      return c * t / d + b;
   }
   static function easeIn(t, b, c, d) /*: 5 2 4 3 1 */
   {
      return c * t / d + b;
   }
   static function easeOut(t, b, c, d) /*: 5 2 4 3 1 */
   {
      return c * t / d + b;
   }
   static function easeInOut(t, b, c, d) /*: 5 2 4 3 1 */
   {
      return c * t / d + b;
   }
}
