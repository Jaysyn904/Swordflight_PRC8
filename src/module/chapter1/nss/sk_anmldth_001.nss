/*Modified version of nw_c2_default7

  Customized OnDeath event handler for harmless wild animals.

  Adjusts killer's alignment away from neutrality and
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

    //int nAlignGE=GetAlignmentGoodEvil(oKiller);
    //int nAlignLC=GetAlignmentLawChaos(oKiller);

    if(GetIsPC(oKiller) && GetLevelByClass(CLASS_TYPE_DRUID, oKiller) >= 1)
     {
      FloatingTextStringOnCreature("You have killed a harmless animal.",oKiller);
      AdjustAlignment(oKiller, ALIGNMENT_CHAOTIC,3);
      //AdjustAlignment(oKiller, ALIGNMENT_NEUTRAL,-3);
      //DelayCommand(1.0,FloatingTextStringOnCreature("Your alignment has shifted away from neutrality.",oPC));
     }

    else if(GetIsPC(oKiller))
     {
      FloatingTextStringOnCreature("You have killed a harmless animal.",oKiller);
      AdjustAlignment(oKiller, ALIGNMENT_CHAOTIC,1);
      //AdjustAlignment(oKiller, ALIGNMENT_NEUTRAL,-1);
      //DelayCommand(1.0,FloatingTextStringOnCreature("Your alignment has shifted away from neutrality.",oPC));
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
