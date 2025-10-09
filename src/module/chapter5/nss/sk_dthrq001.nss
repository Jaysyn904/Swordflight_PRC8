//Modified version of "nw_c2_default7"
//removes crafting drop & Alignment hit for killing commoner

#include "x0_i0_spawncond"
#include "x3_inc_horse"

void main()
{

    //object oKiller = GetLastKiller();

    string sTag=GetTag(OBJECT_SELF);
    string sID=GetStringRight(sTag,1);
    object oDoor=GetNearestObjectByTag("dr_rogquestx00"+sID);

    SetLocalInt(oDoor,"GOLEMDEAD",TRUE);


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
