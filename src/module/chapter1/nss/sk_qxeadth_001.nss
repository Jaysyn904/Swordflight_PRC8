//OnDeath script for Quirixea
//Based on NW_C2_DEFAULT7

#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_aranea");
 int nXP=GetJournalQuestExperience("j_aranea");

 if (nJournal < 1)
  {
   AddJournalQuestEntry("j_aranea",1,oPC);
   GiveXPToCreature(oPC,nXP);
   SendMessageToPC(oPC,"You have discovered and slain Quirixea.");
  }

 else if (nJournal >= 2)
  {
   AddJournalQuestEntry("j_aranea",3,oPC);
   GiveXPToCreature(oPC,nXP);
   SendMessageToPC(oPC,"You have slain Quirixea.");
  }

    // Call to allies to let them know we're dead
    SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

    //Shout Attack my target, only works with the On Spawn In setup
    SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);
    ExecuteScript("prc_npc_death", OBJECT_SELF);
}
