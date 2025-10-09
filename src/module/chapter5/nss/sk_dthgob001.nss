/*Modified version of nw_c2_default7
Handle Recall on Death*/


#include "x2_inc_compon"
#include "x0_i0_spawncond"


void main()
{
 object oPC=GetFirstPC();
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 location lSelf=GetLocation(OBJECT_SELF);
 int nXP=GetJournalQuestExperience("j_gund");
 //int nHob=GetLocalInt(GetModule()"HOBBOSSDTH");

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSelf);
 SpeakString("The Hobgoblin leader's body is teleported away after his apparent death.");
 SetLocalFloat(GetModule(),"MAINQUEST",1.7);
 GiveXPToCreature(oPC,nXP/12);
 AddJournalQuestEntry("j_gund",2,oPC);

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
