void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_ilmt");
 object oGrate=GetObjectByTag("monkgrate001");
 object oNote=GetObjectByTag("wp_monkpath001");

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SendMessageToPC(oPC,"You have completed all of Nasirak's missions.");
 GiveXPToCreature(oPC,nXP/2);
 SetMapPinEnabled(oNote,1);
 SetUseableFlag(oGrate,TRUE);
 CreateItemOnObject("sewerkey005",oPC);
 SetLocked(oGrate,TRUE);
 SetLockKeyRequired(oGrate,TRUE);
 SetLockKeyTag(oGrate,"sewerkey005");
 AddJournalQuestEntry("j_monk",1,oPC);
}
