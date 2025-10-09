void main()
{
 object oPC=GetPCSpeaker();
 effect eMind=ExtraordinaryEffect(EffectImmunity(IMMUNITY_TYPE_MIND_SPELLS));
 effect eDeath=ExtraordinaryEffect(EffectImmunity(IMMUNITY_TYPE_DEATH));
 effect eDrain=ExtraordinaryEffect(EffectImmunity(IMMUNITY_TYPE_NEGATIVE_LEVEL));
 effect eDecrease=ExtraordinaryEffect(EffectImmunity(IMMUNITY_TYPE_ABILITY_DECREASE));
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);
 int nRnd=Random(180)+1;
 float fAdd=IntToFloat(nRnd);
 float fTime=2160.0+fAdd;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eMind,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDeath,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDrain,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDecrease,oPC,fTime);
 GiveXPToCreature(oPC,15+d10());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
