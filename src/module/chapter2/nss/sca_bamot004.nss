void main()
{
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nXP=GetJournalQuestExperience("j_bamot");

 if (nTalk==1)
  {
   AddJournalQuestEntry("j_bamot",2,oPC);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
