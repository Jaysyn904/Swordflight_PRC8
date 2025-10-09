/*Modified version of nw_c2_default7
Handles Gobliln Chieftan's Death*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 object oMod=GetModule();
 int nXP=GetJournalQuestExperience("j_dog");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dog");

 if (nQuest==3)
  {
   AddJournalQuestEntry("j_dog",5,oPC);
   GiveXPToCreature(oPC,nXP);
  }

 else
  {
   AddJournalQuestEntry("j_dog",4,oPC);
   GiveXPToCreature(oPC,nXP/2);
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
