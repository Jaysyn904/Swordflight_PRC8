#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gnomehunt");
 int nXP=GetJournalQuestExperience("j_gnomehunt");

 if (GetLocalInt(OBJECT_SELF,"PCTALK") < 1)
  {
   if (nQuest < 2)
    AddJournalQuestEntry("j_gnomehunt",5,oPC);

   else if (nQuest==2)
    AddJournalQuestEntry("j_gnomehunt",8,oPC);

   else if (nQuest==3)
    AddJournalQuestEntry("j_gnomehunt",10,oPC);

   else if (nQuest==4)
    AddJournalQuestEntry("j_gnomehunt",11,oPC);

   else if (nQuest==6)
    AddJournalQuestEntry("j_gnomehunt",13,oPC);

   else if (nQuest==7)
    AddJournalQuestEntry("j_gnomehunt",14,oPC);

   else if (nQuest==9)
    AddJournalQuestEntry("j_gnomehunt",15,oPC);

   else if (nQuest > 11 && nQuest < 16)
    AddJournalQuestEntry("j_gnomehunt",16,oPC);

   GiveXPToCreature(oPC,nXP/6);
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalInt(GetModule(),"ZEBLIPFOUND",1);
  }

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
 //NOT a good idea to use the Shout below. Potential for serious faction bugs.
 //SpeakString("NW_ATTACK_MY_TARGET",TALKVOLUME_SILENT_TALK);
}
