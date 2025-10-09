void main()
{
 object oJump=GetObjectByTag("wp_dump001");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
 JumpToObject(oJump);
}
