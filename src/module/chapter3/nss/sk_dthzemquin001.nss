/*Modified version of nw_c2_default7

  Default OnDeath event handler for NPCs.

  Adjusts killer's alignment if appropriate and
  alerts allies to our death.

  This version avoids updating the "Murder" variable.*/

#include "x0_i0_henchman"
#include "x2_inc_compon"
//#include "x0_i0_spawncond"

void main()
{
    object oKiller=GetFirstPC();
    effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
    location lSelf=GetLocation(OBJECT_SELF);
    int nQuest=GetLocalInt(oKiller,"NW_JOURNAL_ENTRYj_zemquin");
    int nXP=GetJournalQuestExperience("j_zemquin");

     /*
     int nMurder=GetLocalInt(GetModule(),"MURDER");
     int nAsc=GetAssociateType(oKiller);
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

    /*if (GetIsPC(oKiller))
     {
      SetLocalInt(GetModule(),"MURDER",nMurder+1);
     }*/

    if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_GOOD)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 5);
     FloatingTextStringOnCreature("You sought to kill an innocent person.",oKiller);
    }

    else if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_NEUTRAL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 3);
     FloatingTextStringOnCreature("You sought to kill an innocent person.",oKiller);
    }

    else if(GetIsPC(oKiller) && GetAlignmentGoodEvil(oKiller)==ALIGNMENT_EVIL)
    {
     AdjustAlignment(oKiller, ALIGNMENT_EVIL, 1);
     FloatingTextStringOnCreature("You sought to kill an innocent person.",oKiller);
    }

   if (!GetIsPC(oKiller) && GetAssociateType(OBJECT_SELF)==ASSOCIATE_TYPE_DOMINATED && GetIsPC(GetMaster(OBJECT_SELF)))
    {
     AdjustAlignment(GetMaster(OBJECT_SELF),ALIGNMENT_EVIL,d2());
     FloatingTextStringOnCreature("You sought to lead an innocent to his death.",GetMaster(OBJECT_SELF));
    }

   /*if (GetIsPC(oKiller) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oKel)
       && GetLocalInt(oKel,"HENCHBREAK") < 1)
    {
     SetLocalInt(oKel,"HENCHBREAK",1);
    }*/

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSelf);
 SpeakString("Bliffmin falls to the ground, but before you can confirm that he is dead, he appears to be teleported away. A few items he was carrying drop to the ground.");

 if (nQuest < 1)
  {
   SendMessageToPC(oKiller,"You have bypassed Bliffmin Zemquin's quest with direct action.");
   GiveXPToCreature(oKiller,nXP+d100(2));
   SetPlotFlag(GetObjectByTag("swrtube001"),FALSE);
  }

    // Call to allies to let them know we're dead
    SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

    //Shout Attack my target, only works with the On Spawn In setup
    SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);

    /* NOTE: the OnDeath user-defined event does not
    // trigger reliably and should probably be removed
    if(GetSpawnInCondition(NW_FLAG_DEATH_EVENT))
    {
         SignalEvent(OBJECT_SELF, EventUserDefined(1007));
    }*/
  craft_drop_items(oKiller);
}
