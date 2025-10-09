void main()
{
 object oPC=GetPCSpeaker();
 effect eVisA=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 effect eVisB=EffectVisualEffect(VFX_FNF_DISPEL_GREATER);
 int nXP=15+d10();
 location lSelf=GetLocation(OBJECT_SELF);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisA,lSelf);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVisB,lSelf);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
