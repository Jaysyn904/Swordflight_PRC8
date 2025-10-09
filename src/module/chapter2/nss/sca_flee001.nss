void main()
{
 object oPC=GetPCSpeaker();

 ActionMoveAwayFromObject(oPC,TRUE,15.0);
 DestroyObject(OBJECT_SELF,5.0);
}
