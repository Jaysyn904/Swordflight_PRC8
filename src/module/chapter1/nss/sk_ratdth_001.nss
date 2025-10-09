//Special OnDeath Script for Rats in the Shifting Sands.
//Based on NW_C2_DEFAULT7
#include "x0_i0_spawncond"

void main()
{
    int nDead = GetLocalInt(GetModule(),"RATCOUNT") + 1;

    SetLocalInt(GetModule(),"RATCOUNT", nDead);

    if (nDead >= 13)
    {
        SetLocalInt(GetModule(),"RATPLOT",3);
        //Use DelayCommand on next?
        //Will this trigger reliably?
        SignalEvent(GetArea(OBJECT_SELF),EventUserDefined(100));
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
    ExecuteScript("prc_npc_death", OBJECT_SELF);
}
