//Modified version of nw_c2_default7

#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 object oBar=GetObjectByTag("barghun001");
 int nXP=GetJournalQuestExperience("j_barghun");
 int nCount=GetLocalInt(GetModule(),"BRGFOE")+1;

 if (nCount==3)
  {
   GiveXPToCreature(oPC,nXP/2);
   SendMessageToPC(oPC,"You have brought an end to Barghun's treacherous former partners.");
   AddJournalQuestEntry("j_barghun",5,oPC);
   //SetLocalInt(oBar,"PCTALK",4);
   AssignCommand(oBar,SpeakString("That takes care of those villains. A good day's work."));
  }

 else
  {
   SetLocalInt(GetModule(),"BRGFOE",nCount);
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
