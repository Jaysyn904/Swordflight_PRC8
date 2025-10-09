/*Modified version of nw_c2_default7
Handles Dwarven Ghost's Death*/

//#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oKiller=GetLastKiller();
 int nAsc=GetAssociateType(oKiller);
 int nFaction=GetLocalInt(GetModule(),"DWARFFACTION");

  if (nAsc != ASSOCIATE_TYPE_NONE)
     {
     //The master is responsible for the actions of his associates.
      oKiller=GetMaster(oKiller);
     }

     //Handles NPC killed by trap
    if (GetObjectType(oKiller) == OBJECT_TYPE_TRIGGER)
     {
      if (GetIsObjectValid(GetTrapCreator(oKiller)))
       {
        oKiller=GetTrapCreator(oKiller);
       }
     }

   if (GetIsPC(oKiller) && nFaction==1)
    {
     SendMessageToPC(oKiller,"Attacking an ally seems to trigger some sort of cursing, reducing your skill and capability.");
     SetXP(oKiller,(GetXP(oKiller)-150));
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
