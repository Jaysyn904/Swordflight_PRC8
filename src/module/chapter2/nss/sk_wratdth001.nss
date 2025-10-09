/*Modified version of nw_c2_default7
Handles Wererat Leader's Death*/


#include "x2_inc_compon"
#include "x0_i0_spawncond"


void main()
{
 object oPC=GetFirstPC();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_wererat");
 int nXP=GetJournalQuestExperience("j_wererat");

 if (nQuest==2)
   AddJournalQuestEntry("j_wererat",4,oPC);

 else
   AddJournalQuestEntry("j_wererat",3,oPC);

 GiveXPToCreature(oPC,nXP);
 FloatingTextStringOnCreature("You have slain the leader of the wererats plaguing the Calimport sewers and broken their power.",oPC);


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
