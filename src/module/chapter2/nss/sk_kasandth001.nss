/*Modified version of nw_c2_default7

  Default OnDeath event handler for Kasan Sarojal.

  Adjusts killer's alignment, alerts allies to our death,
  and updates journal.*/


#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
    object oPC=GetLastKiller();
    int nAsc=GetAssociateType(oPC);
    int nXP=GetJournalQuestExperience("j_assassinA");

    if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

     //Handles NPC killed by trap
    if (GetObjectType(oPC) == OBJECT_TYPE_TRIGGER)
     {
      if (GetIsObjectValid(GetTrapCreator(oPC)))
       {
        oPC=GetTrapCreator(oPC);
       }
     }

    if(GetIsPC(oPC) && GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
    {
     AdjustAlignment(oPC, ALIGNMENT_EVIL, 6);
     FloatingTextStringOnCreature("You have killed an innocent person.",oPC);
    }

    else if(GetIsPC(oPC) && GetAlignmentGoodEvil(oPC)==ALIGNMENT_NEUTRAL)
    {
     AdjustAlignment(oPC, ALIGNMENT_EVIL, 4);
     FloatingTextStringOnCreature("You have killed an innocent person.",oPC);
    }

    else if(GetIsPC(oPC) && GetAlignmentGoodEvil(oPC)==ALIGNMENT_EVIL)
    {
     AdjustAlignment(oPC, ALIGNMENT_EVIL, 2);
     FloatingTextStringOnCreature("You have killed an innocent person.",oPC);
    }

    AddJournalQuestEntry("j_assassinA",2,oPC);
    GiveXPToCreature(oPC,nXP/2);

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
	craft_drop_items(oPC);
  
	ExecuteScript("prc_npc_death", OBJECT_SELF);
	ExecuteScript("prc_pwondeath", OBJECT_SELF);
}
