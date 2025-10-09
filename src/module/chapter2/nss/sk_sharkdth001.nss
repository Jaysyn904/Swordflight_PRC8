//OnDeath event handler for sharks in tavern
//Based on nw_c2_default7

#include "x0_i0_spawncond"

void main()
{
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);
 int nCount=GetLocalInt(GetModule(),"SHARKCOUNT")+1;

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

 if (nCount==4)
  {
   SendMessageToPC(oPC,"The sharks have all been slain.");
   AddJournalQuestEntry("j_shark",2,oPC);
  }

 SetLocalInt(GetModule(),"SHARKCOUNT",nCount);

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
	ExecuteScript("prc_pwondeath", OBJECT_SELF);

}