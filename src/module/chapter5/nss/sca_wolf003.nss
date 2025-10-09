void main()
{
 object oPC=GetPCSpeaker();
 object oWolfA=GetObjectByTag("werewolf101");
 object oWolfB=GetObjectByTag("werewolf102");
 object oWolfC=GetObjectByTag("werewolf103");
 object oDoor=GetObjectByTag("dr_drdquest001");

 AssignCommand(oWolfA,ActionMoveToObject(oDoor,TRUE));
 AssignCommand(oWolfB,ActionMoveToObject(oDoor,TRUE));
 AssignCommand(oWolfC,ActionMoveToObject(oDoor,TRUE));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SendMessageToPC(oPC,"You freed some captives of the werewolves.");
 GiveXPToCreature(oPC,125);
 DestroyObject(oWolfA,4.5);
 DestroyObject(oWolfB,4.5);
 DestroyObject(oWolfC,4.5);
}
