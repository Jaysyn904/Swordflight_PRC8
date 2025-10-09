/*Modified version of nw_c2_default7

  OnDeath event handler for Gaduish.

  Adjusts killer's alignment if appropriate and
  alerts allies to our death.

  Also alerts PC if Gaduish killed by someone else. */


#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
    object oKiller = GetLastKiller();
    object oPC=GetFirstPC();
    int nAsc=GetAssociateType(oKiller);

     if (nAsc != ASSOCIATE_TYPE_NONE)
     {
     //The master is responsible for the actions of his associates.
      oKiller=GetMaster(oKiller);
     }

    if (!GetIsPC(oKiller))
     {
      FloatingTextStringOnCreature("Unfortunately, Gaduish has been slain by his rebelling slaves. As a result, you may never learn the full story behind these events.", GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC));
      AddJournalQuestEntry("j_gaduish",3,oPC,TRUE,TRUE);
     }

   if (GetIsPC(oKiller))
    {
     if(GetAlignmentGoodEvil(oKiller)==ALIGNMENT_GOOD)
      {
       AdjustAlignment(oKiller, ALIGNMENT_EVIL, 6);
       FloatingTextStringOnCreature("You have killed an innocent person.",oKiller);
      }

     else if(GetAlignmentGoodEvil(oKiller)==ALIGNMENT_NEUTRAL)
      {
       AdjustAlignment(oKiller, ALIGNMENT_EVIL, 4);
       FloatingTextStringOnCreature("You have killed an innocent person.",oKiller);
      }

     else if(GetAlignmentGoodEvil(oKiller)==ALIGNMENT_EVIL)
      {
       AdjustAlignment(oKiller, ALIGNMENT_EVIL, 2);
       FloatingTextStringOnCreature("You have killed an innocent person.",oKiller);
      }

      AddJournalQuestEntry("j_gaduish",4,oKiller);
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
