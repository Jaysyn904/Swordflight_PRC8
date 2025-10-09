void main()
{
 object oPC=GetPCSpeaker();
 effect eSong=EffectVisualEffect(VFX_DUR_BARD_SONG);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eSong,OBJECT_SELF);
 GiveXPToCreature(oPC,75);
 SendMessageToPC(oPC,"You have enhanced your bardic abilities a little.");
}
