void main()
{
 object oPC=GetPCSpeaker();

 ActionMoveAwayFromObject(oPC);
 DestroyObject(OBJECT_SELF,7.5);
}
