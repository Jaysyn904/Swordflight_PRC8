//OnDeath Script for the Strange Monk

//#include "x2_inc_compon"
//#include "x0_i0_spawncond"

void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 effect eFlame=EffectVisualEffect(VFX_COM_HIT_FIRE);
 location lSelf=GetLocation(OBJECT_SELF);
 //Perhaps use instead: VFX_IMP_FLAME_M,VFX_IMP_PULSE_FIRE,VFX_FNF_GAS_EXPLOSION_FIRE

 AddJournalQuestEntry("j_zarala",5,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eFlame,OBJECT_SELF);
 SpeakString("Upon his death, the strange monk bursts into flame, destroying anything he might have been carrying.");
 CreateObject(OBJECT_TYPE_PLACEABLE,"plc_flamemedium",lSelf);

  // Call to allies to let them know we're dead
  SpeakString("NW_I_AM_DEAD", TALKVOLUME_SILENT_TALK);

  //Shout Attack my target, only works with the On Spawn In setup
  SpeakString("NW_ATTACK_MY_TARGET", TALKVOLUME_SILENT_TALK);
  ExecuteScript("prc_npc_death", OBJECT_SELF);
}
