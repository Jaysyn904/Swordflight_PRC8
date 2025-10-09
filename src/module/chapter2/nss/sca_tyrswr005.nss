void main()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");
 int nCount=GetLocalInt(GetModule(),"TYRSWRDTH");
 int nReward=(6-nCount)*25;

 if (nJournal==1)
  {
   GiveXPToCreature(oPC,nReward);
   SendMessageToPC(oPC,"You have found the party of Tyrrans.");
   AddJournalQuestEntry("j_tyrswr",4,oPC);
  }

 else if (nJournal==2)
  {
   AddJournalQuestEntry("j_tyrswr",5,oPC);
  }

 else if (nJournal==3)
  {
   GiveXPToCreature(oPC,nReward);
   SendMessageToPC(oPC,"You have found the party of Tyrrans.");
   AddJournalQuestEntry("j_tyrswr",6,oPC);
  }

 SetLocalInt(GetArea(OBJECT_SELF),"TYRSWRTALK",1);
}
