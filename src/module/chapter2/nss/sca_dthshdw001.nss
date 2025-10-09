void main()
{
 object oPC=GetPCSpeaker();
 object oAsnA=OBJECT_SELF;
 object oAsnB=GetObjectByTag("rndassassin101");
 object oAsnC=GetObjectByTag("rndassassin102");
 object oAsnD=GetObjectByTag("rndassassin103");
 object oAsnE=GetObjectByTag("rndassassin104");
 int nXP=GetJournalQuestExperience("j_dthshdw");

 AssignCommand(oAsnA,ActionMoveAwayFromObject(oPC,TRUE,15.0));
 DestroyObject(oAsnA,5.0);
 AssignCommand(oAsnB,ActionMoveAwayFromObject(oPC,TRUE,15.0));
 DestroyObject(oAsnB,5.0);
 AssignCommand(oAsnC,ActionMoveAwayFromObject(oPC,TRUE,15.0));
 DestroyObject(oAsnC,5.0);
 AssignCommand(oAsnD,ActionMoveAwayFromObject(oPC,TRUE,15.0));
 DestroyObject(oAsnD,5.0);
 AssignCommand(oAsnE,ActionMoveAwayFromObject(oPC,TRUE,15.0));
 DestroyObject(oAsnE,5.0);
 SendMessageToPC(oPC,"The assassins depart.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
