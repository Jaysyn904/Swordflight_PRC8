

#include "x2_inc_compon"
#include "x0_i0_spawncond"
//#include "x3_inc_horse"

void main()
{
 object oPC = GetLastKiller();

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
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

 if (GetIsPC(oPC))
  {
   AddJournalQuestEntry("j_animalship",4,oPC);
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
    craft_drop_items(oPC);
	
	ExecuteScript("prc_npc_death", OBJECT_SELF);
	ExecuteScript("prc_pwondeath", OBJECT_SELF);
}
