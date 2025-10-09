void main()
{
 object oPC=GetPCSpeaker();
 object oFeyA=GetObjectByTag("mirsatyr101");
 object oFeyB=GetObjectByTag("mirsatyr102");
 object oFeyC=GetObjectByTag("mirsatyr103");
 object oFeyD=GetObjectByTag("mirsatyr104");
 object oFeyE=GetObjectByTag("mirsatyr105");
 object oFeyF=GetObjectByTag("mirsatyr106");
 object oFeyG=GetObjectByTag("mirnymph101");
 object oFeyH=GetObjectByTag("mirnymph102");

 SendMessageToPC(oPC,"You dispersed the satyrs without a fight.");
 GiveXPToCreature(oPC,375);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 AssignCommand(oFeyA,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oFeyB,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oFeyC,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oFeyD,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oFeyE,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oFeyF,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oFeyG,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oFeyH,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 DestroyObject(oFeyA,5.0);
 DestroyObject(oFeyB,5.0);
 DestroyObject(oFeyC,5.0);
 DestroyObject(oFeyD,5.0);
 DestroyObject(oFeyE,5.0);
 DestroyObject(oFeyF,5.0);
 DestroyObject(oFeyG,5.0);
 DestroyObject(oFeyH,5.0);
}
