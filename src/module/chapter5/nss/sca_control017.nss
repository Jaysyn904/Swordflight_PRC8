void main()
{
 object oPC=GetPCSpeaker();
 effect eCon=ExtraordinaryEffect(EffectAbilityIncrease(ABILITY_CONSTITUTION,3));
 effect eRegen=ExtraordinaryEffect(EffectRegenerate(2,6.0));
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);
 int nRnd=Random(180)+1;
 float fAdd=IntToFloat(nRnd);
 float fTime=2160.0+fAdd;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eCon,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eRegen,oPC,fTime);
 GiveXPToCreature(oPC,15+d10());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
