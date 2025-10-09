void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_bamot");
 object oDoor=GetObjectByTag("pl_specjail002");

 SetLocked(oDoor,FALSE);
 AddJournalQuestEntry("j_bamot",4,oPC);
 GiveXPToCreature(oPC,nXP/2);
 SetLocalInt(OBJECT_SELF,"PCTALK",0);
}
