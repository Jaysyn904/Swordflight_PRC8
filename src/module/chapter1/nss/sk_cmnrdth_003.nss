/*Modified version of nw_c2_default7

  Default OnDeath event handler for NPCs.

  Adjusts killer's alignment if appropriate and
  alerts allies to our death.*/


#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
    object oKiller = GetLastKiller();
    int nAsc=GetAssociateType(oKiller);

     if (nAsc != ASSOCIATE_TYPE_NONE)
     {
     //The master is responsible for the actions of his associates.
      oKiller=GetMaster(oKiller);
     }

    if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_GOOD)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 3);
     FloatingTextStringOnCreature("You have killed someone without sufficient reason.",oKiller);
    }

    else if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_NEUTRAL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 2);
     FloatingTextStringOnCreature("You have killed someone without sufficient reason.",oKiller);
    }

    else if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_EVIL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 1);
     FloatingTextStringOnCreature("You have killed someone without sufficient reason.",oKiller);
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
  craft_drop_items(oKiller);
  ExecuteScript("prc_npc_death", OBJECT_SELF);
}
