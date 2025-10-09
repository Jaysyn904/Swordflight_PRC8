/*Modified version of nw_c2_default7
Handles Hive Mother's Death*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_beetle");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_beetle");

 if (nQuest > 0 && nQuest < 3)
  {
   AddJournalQuestEntry("j_beetle",3,oPC);
   GiveXPToCreature(oPC,nXP/4);
  }

 else
  {
   SendMessageToPC(oPC,"You have slain the Hive Mother of this group of beetles, making them a much less serious threat.");
   GiveXPToCreature(oPC,50);
  }

 // Call to allies to let them know we're dead
    SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

    //Shout Attack my target, only works with the On Spawn In setup
    SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);

    // NOTE: the OnDeath user-defined event does not
    // trigger reliably and should probably be removed
    if(GetSpawnInCondition(NW_FLAG_DEATH_EVENT))
    {
         SignalEvent(OBJECT_SELF, EventUserDefined(1007));
    }
}
