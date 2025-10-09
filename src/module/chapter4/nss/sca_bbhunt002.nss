void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_beholdband");

 GiveXPToCreature(oPC,nXP);
 AddJournalQuestEntry("j_beholderband",5,oPC);
 AddJournalQuestEntry("j_escapeA",1,oPC);
 AddJournalQuestEntry("j_escapeC",2,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
