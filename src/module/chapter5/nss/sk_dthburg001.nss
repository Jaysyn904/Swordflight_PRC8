/*Modified version of nw_c2_default7
Handles Burgell's Death*/


#include "x2_inc_compon"
#include "x0_i0_spawncond"


void main()
{
 object oKiller = GetLastKiller();
 int nAsc=GetAssociateType(oKiller);
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 location lSelf=GetLocation(OBJECT_SELF);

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

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSelf);
 SpeakString("Burgell teleports away just as he is about to be killed.");
 GiveXPToCreature(oKiller,50);

 if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_GOOD)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 6);
     FloatingTextStringOnCreature("You attempted to kill an innocent person.",oKiller);
    }

    else if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_NEUTRAL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 4);
     FloatingTextStringOnCreature("You attempted to kill an innocent person.",oKiller);
    }

    else if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_EVIL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 2);
     FloatingTextStringOnCreature("You attempted to kill an innocent person.",oKiller);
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
