/*Modified version of nw_c2_default7
Handles Ulaz's Death*/


#include "x2_inc_compon"
#include "x0_i0_spawncond"


void main()
{
 object oPC=GetFirstPC();
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 location lSelf=GetLocation(OBJECT_SELF);
 int nXP=GetJournalQuestExperience("j_rndfarm");
 int nHob=GetLocalInt(GetModule(),"HOBBOSSDTH");

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSelf);
 SpeakString("The Hobgoblin leader's body is teleported away after his apparent death.");
 SetLocalInt(GetModule(),"HOBBOSSDTH",nHob+1);
 GiveXPToCreature(oPC,nXP/2);

 if (nHob > 1)
  AddJournalQuestEntry("j_rndfarm",5,oPC);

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
}
