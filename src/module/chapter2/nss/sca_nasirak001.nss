void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_ilmt");
 int nNote=GetLocalInt(GetModule(),"TITANNOTE");
 object oPin=GetObjectByTag("wp_titannote001");

 AddJournalQuestEntry("j_ilmt",2,oPC);

 if (nNote==2)
  {
   AddJournalQuestEntry("j_ilmtA",3,oPC);
  }

 else if (nNote==1)
  {
   AddJournalQuestEntry("j_ilmtA",2,oPC);
  }

 else
  {
   AddJournalQuestEntry("j_ilmtA",1,oPC);
  }

 AddJournalQuestEntry("j_ilmtB",1,oPC);
 AddJournalQuestEntry("j_ilmtC",1,oPC);
 GiveXPToCreature(oPC,nXP/5);
 SendMessageToPC(oPC,"You have delivered Hamad's contribution and are ready for the next stage of this mission.");
 SetMapPinEnabled(oPin,1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
