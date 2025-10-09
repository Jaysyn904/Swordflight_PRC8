void main()
{
 object oPC=GetPCSpeaker();
 object oWolfA=GetObjectByTag("prisoner201");
 object oWolfB=GetObjectByTag("prisoner202");
 object oWolfC=GetObjectByTag("prisoner203");
 object oWolfD=GetObjectByTag("prisoner204");
 object oWolfE=GetObjectByTag("prisoner205");
 object oMove=GetObjectByTag("wp_escape001");

 AssignCommand(oWolfA,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oWolfB,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oWolfC,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oWolfD,ActionMoveToObject(oMove,TRUE));
 AssignCommand(oWolfE,ActionMoveToObject(oMove,TRUE));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SendMessageToPC(oPC,"You freed some captives of the werewolves.");
 GiveXPToCreature(oPC,150);
 DestroyObject(oWolfA,4.5);
 DestroyObject(oWolfB,4.5);
 DestroyObject(oWolfC,4.5);
 DestroyObject(oWolfD,4.5);
 DestroyObject(oWolfE,4.5);
}
