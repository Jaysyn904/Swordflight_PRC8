void main()
{
 object oPC=GetPCSpeaker();
 object oMar=GetObjectByTag("maras001");

 AssignCommand(oMar,ActionMoveAwayFromObject(oPC,TRUE,15.0));
 DestroyObject(oMar,7.5);
 SetLocalInt(OBJECT_SELF,"INITIALCONV",4);
}
