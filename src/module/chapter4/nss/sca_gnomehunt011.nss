void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_gnomehunt");

 CreateItemOnObject("umap001",oPC);
 AddJournalQuestEntry("j_gnomehunt",17,oPC);
 AddJournalQuestEntry("j_escapeB",1,oPC);
 AddJournalQuestEntry("j_escapeC",2,oPC);
 GiveXPToCreature(oPC,nXP);
}
