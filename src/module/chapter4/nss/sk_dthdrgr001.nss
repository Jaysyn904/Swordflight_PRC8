/*Modified version of nw_c2_default7
Handles Duergar Leader's Death*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 object oArea=GetArea(OBJECT_SELF);
 int nXP=GetJournalQuestExperience("j_duergar");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_duergar");

 if (nQuest < 1)
  {
   SendMessageToPC(oPC,"You slew the Duergar rather than learn what quest he might have had to offer. Hopefully exploring on your own will unconver anything important you failed to learn from him.");
   GiveXPToCreature(oPC,nXP/2);
  }

 else if (nQuest < 4)
  {
   AddJournalQuestEntry("j_duergar",3,oPC);
   GiveXPToCreature(oPC,nXP/2);
  }

 SetLocalInt(oArea,"RESTYES",TRUE);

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
