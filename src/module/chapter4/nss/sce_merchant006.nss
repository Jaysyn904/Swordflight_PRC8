void main()
{
 object oPC=GetFirstPC();
 object oMod=GetModule();
 int nQuestA=GetLocalInt(oMod,"KEZIBFOUND");
 int nQuestB=GetLocalInt(oMod,"SCHNABARFOUND");
 int nQuestC=GetLocalInt(oMod,"SCHNELLAFOUND");
 int nQuestD=GetLocalInt(oMod,"ZEBLIPFOUND");
 int nQuestE=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gnomehunt");
 int nXP=GetJournalQuestExperience("j_gnomehunt");

 if (nQuestA==2 && nQuestB==2 && nQuestC==2 && nQuestD==2 && nQuestE < 17)
  {
   CreateItemOnObject("umap001",oPC);
   AddJournalQuestEntry("j_gnomehunt",17,oPC);
   AddJournalQuestEntry("j_escapeB",1,oPC);
   AddJournalQuestEntry("j_escapeC",2,oPC);
   GiveXPToCreature(oPC,nXP);
  }
}
