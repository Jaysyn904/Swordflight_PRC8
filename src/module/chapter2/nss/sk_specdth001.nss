/*Modified version of nw_c2_default7
Default OnDeath event handler for special Greater Spectre.
Gives extra XP and updates journal and sets conversation variable on ghost*/

#include "x2_inc_compon"
#include "x0_i0_spawncond"

void main()
{
 object oPC=GetFirstPC();
 object oGhost=GetObjectByTag("hhghost001");
 int nXP=GetJournalQuestExperience("j_haunt");

 SetLocalInt(oGhost,"PCTALK",4);
 GiveXPToCreature(oPC,nXP/4);
 AddJournalQuestEntry("j_haunt",6,oPC);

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
