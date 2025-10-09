/*Modified version of nw_c2_default7
Handles Dwarven Ghost's Death*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oArea=GetObjectByTag("ar_dhalla001");
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);

 SetLocalInt(oArea,"DGHOST"+sID,0);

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
