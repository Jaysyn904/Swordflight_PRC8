void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_FNF_LOS_HOLY_20);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,GetLocation(OBJECT_SELF));
 GiveXPToCreature(oPC,125);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
