void main()
{
 SetLocalInt(GetModule(),"RATPLOT",6);

 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,80);
//AssignCommand(OBJECT_SELF,ActionMoveAwayFromObject(oPC,FALSE,20.0));
 AssignCommand(OBJECT_SELF,ActionMoveToObject(GetObjectByTag("Sewergrate01"),TRUE,1.0));
 DestroyObject(OBJECT_SELF,8.0);

}
