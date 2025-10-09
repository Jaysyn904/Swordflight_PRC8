void main()
{
 object oPC=GetPCSpeaker();
 location lSpwn=GetLocation(OBJECT_SELF);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);

 PlayAnimation(ANIMATION_LOOPING_CONJURE1,1.0,3.0);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
 CreateObject(OBJECT_TYPE_CREATURE,"marilith101",lSpwn);
 SendMessageToPC(oPC,"You got to witness some unusual conjurations.");
 GiveXPToCreature(oPC,100);
}
