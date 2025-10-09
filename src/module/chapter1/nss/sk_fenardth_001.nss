//Fenar's OnDeath Script.

#include "x0_i0_spawncond"

void main()
{
    object oPC=GetLastKiller();
    int nHal=GetLocalInt(GetModule(),"ZATBOOK");
    int nStrt=GetLocalInt(OBJECT_SELF,"STARTFIGHT");
    int nAsc=GetAssociateType(oPC);

   if (nAsc != ASSOCIATE_TYPE_NONE)
    {
     //The master is responsible for the actions of his associates.
     oPC=GetMaster(oPC);
    }

    if (nStrt==FALSE && GetIsPC(oPC))
     {
      AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
      FloatingTextStringOnCreature("You have killed someone with very questionable justification.",oPC);
     }

    if (nHal==1 && GetIsPC(oPC))
     {
      AddJournalQuestEntry("j_zatbook",3,oPC);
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
