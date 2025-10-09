/*Modified version of nw_c2_default7
Handles Banshee's Death*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_elftower");
 object oArea=GetObjectByTag("ar_elftower002");

 AddJournalQuestEntry("j_elftower",4,oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(oArea,"DROWAMBUSH",1);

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
