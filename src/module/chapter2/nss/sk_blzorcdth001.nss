/*Modified version of nw_c2_default7
Handles death of Blazing Axes Heroes*/


#include "x2_inc_compon"
#include "x0_i0_spawncond"


void main()
{
 object oPC=GetFirstPC();
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 location lSelf=GetLocation(OBJECT_SELF);
 object oArea=GetArea(OBJECT_SELF);
 int nQuest=GetLocalInt(GetModule(),"BLZORCCOUNT")+1;

 if (nQuest==5)
  {
   SetLocalInt(GetModule(),"MMORCQUEST",2);
   AddJournalQuestEntry("j_orcmtn",2,oPC);
   FloatingTextStringOnCreature("Your raiding has done much to disrupt the siege. Perhaps it is finally time for more direct measures.",oPC);
  }

 SetLocalInt(GetModule(),"BLZORCCOUNT",nQuest);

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
