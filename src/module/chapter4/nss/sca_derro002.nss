void main()
{
 location lSpwn=GetLocation(GetObjectByTag("wp_cactus001"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 PlayAnimation(ANIMATION_LOOPING_CONJURE1,1.0,3.0);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_cactus001",lSpwn,TRUE);
}
