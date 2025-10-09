void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_zartrain");

 AddJournalQuestEntry("j_zartrain",6,oPC);
 AddJournalQuestEntry("j_lute",1,oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",5);
}
