void main()
{
 object oPC=GetPCSpeaker();

 ActionMoveAwayFromObject(oPC,TRUE);
 DestroyObject(OBJECT_SELF,5.0);
}
