void main()
{
 object oPC=GetPCSpeaker();
 object oDrowA=GetObjectByTag("drow101");
 object oDrowB=GetObjectByTag("drow102");
 object oDrowC=GetObjectByTag("drow103");
 object oDrowD=GetObjectByTag("drow104");
 object oDrowE=GetObjectByTag("drow105");
 object oDrowF=GetObjectByTag("drow106");

 SendMessageToPC(oPC,"You dispersed the drow without a fight.");
 GiveXPToCreature(oPC,200);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 AssignCommand(oDrowA,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oDrowB,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oDrowC,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oDrowD,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oDrowE,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 AssignCommand(oDrowF,ActionMoveAwayFromObject(oPC,TRUE,10.0));
 DestroyObject(oDrowA,5.0);
 DestroyObject(oDrowB,5.0);
 DestroyObject(oDrowC,5.0);
 DestroyObject(oDrowD,5.0);
 DestroyObject(oDrowE,5.0);
 DestroyObject(oDrowF,5.0);
}
