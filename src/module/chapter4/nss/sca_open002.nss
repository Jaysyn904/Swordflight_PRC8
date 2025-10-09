void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_IMP_HEAD_NATURE);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 SetLocked(OBJECT_SELF,FALSE);
 GiveXPToCreature(oPC,90+d6(3));
}
