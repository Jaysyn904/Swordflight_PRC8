void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_IMP_KNOCK);

 SetLocked(OBJECT_SELF,FALSE);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
 GiveXPToCreature(oPC,100);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
