void main()
{
 object oPC=GetPCSpeaker();
 object oWolfA=GetObjectByTag("direwolf101");
 object oWolfB=GetObjectByTag("direwolf102");
 object oWolfC=GetObjectByTag("direwolf103");
 object oWolfD=GetObjectByTag("direwolf104");
 object oWolfE=GetObjectByTag("direwolf105");
 object oWolfF=GetObjectByTag("direwolf106");
 object oWolfG=GetObjectByTag("direwolf107");
 object oWolfH=GetObjectByTag("direwolf108");

 AssignCommand(oWolfA,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oWolfB,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oWolfC,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oWolfD,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oWolfE,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oWolfF,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oWolfG,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oWolfH,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 DestroyObject(oWolfA,5.0);
 DestroyObject(oWolfB,5.0);
 DestroyObject(oWolfC,5.0);
 DestroyObject(oWolfD,5.0);
 DestroyObject(oWolfE,5.0);
 DestroyObject(oWolfF,5.0);
 DestroyObject(oWolfG,5.0);
 DestroyObject(oWolfH,5.0);
 GiveXPToCreature(oPC,300);
 SendMessageToPC(oPC,"You get past the wolves without violence.");
}
