/*Modified version of nw_c2_default7
Handles Gorav's Death*/


#include "x2_inc_compon"
#include "x0_i0_spawncond"


void main()
{
 object oPC=GetFirstPC();
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 location lSelf=GetLocation(OBJECT_SELF);
 object oArea=GetArea(OBJECT_SELF);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSelf);
 SpeakString("Upon his death, Garad's body appears to be teleported away. It may be he has made arrangements for his resurrection with a local temple, as adventurers able to afford such things sometimes do.");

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