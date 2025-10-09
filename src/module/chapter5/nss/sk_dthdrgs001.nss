/*Modified version of nw_c2_default7
Handles Tarakondazum's Death*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_tkeep");

 //SetLocalFloat(GetModule(),"MAINQUEST",2.2);
 //AddJournalQuestEntry("j_BountyA",2,oPC);
 AddJournalQuestEntry("j_tkeep",3,oPC);
 SendMessageToPC(oPC,"Tarakondazum has been slain.");
 GiveXPToCreature(oPC,nXP/2);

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
