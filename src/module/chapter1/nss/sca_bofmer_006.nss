void main()
{
 string sArea=GetTag(GetArea(OBJECT_SELF));
 object oMove=GetNearestObjectByTag("innnote001");
 object oJump=GetObjectByTag("bunglopt001");

 if (sArea=="ShiftingSands002")
  {
   ActionMoveToObject(oMove,TRUE);
   ActionJumpToObject(oJump);
  }
}
