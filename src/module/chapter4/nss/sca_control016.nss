void main()
{
 object oPC=GetPCSpeaker();
 effect eStr=ExtraordinaryEffect(EffectAbilityIncrease(ABILITY_STRENGTH,2));
 effect eDex=ExtraordinaryEffect(EffectAbilityIncrease(ABILITY_DEXTERITY,2));
 effect eCon=ExtraordinaryEffect(EffectAbilityIncrease(ABILITY_CONSTITUTION,2));
 effect eInt=ExtraordinaryEffect(EffectAbilityIncrease(ABILITY_INTELLIGENCE,2));
 effect eWis=ExtraordinaryEffect(EffectAbilityIncrease(ABILITY_WISDOM,2));
 effect eCha=ExtraordinaryEffect(EffectAbilityIncrease(ABILITY_CHARISMA,2));
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);
 int nRnd=Random(180)+1;
 float fAdd=IntToFloat(nRnd);
 float fTime=2160.0+fAdd;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eStr,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDex,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eCon,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eInt,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eWis,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eCha,oPC,fTime);
 GiveXPToCreature(oPC,15+d10());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
