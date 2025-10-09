#include "x0_i0_spawncond"

void main()
{
 object oKiller=GetFirstPC();
 int nJournal=GetLocalInt(GetFirstPC(),"NW_JOURNAL_ENTRYj_fey");
 int nXP=GetJournalQuestExperience("j_fey");

 if (nJournal==3 || nJournal==6)
    AddJournalQuestEntry("j_fey",7,GetFirstPC());

 else
   AddJournalQuestEntry("j_fey",5,GetFirstPC());

 GiveXPToCreature(oKiller,nXP/2);

    //Call to allies to let them know we're dead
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
