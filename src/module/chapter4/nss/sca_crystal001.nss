//1 hour=360.0
void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oSchnel=GetObjectByTag("schnella001");
 effect eImmA=SupernaturalEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_ACID,40));
 effect eImmB=SupernaturalEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_COLD,40));
 effect eImmC=SupernaturalEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_ELECTRICAL,40));
 effect eImmD=SupernaturalEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,40));
 effect eImmE=SupernaturalEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_SONIC,40));
 effect eResA=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_ACID,4));
 effect eResB=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_COLD,4));
 effect eResC=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_ELECTRICAL,4));
 effect eResD=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_FIRE,4));
 effect eResE=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_SONIC,4));
 float fTime=4320.0;
 int nSpCraft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmA,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmB,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmC,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmD,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmE,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResA,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResB,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResC,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResD,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResE,oPC,fTime);

 if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmA,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmB,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmC,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmD,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmE,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResA,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResB,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResC,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResD,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResE,oZar,fTime);
  }

 if (GetAssociateType(oSchnel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSchnel);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmA,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmB,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmC,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmD,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmE,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResA,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResB,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResC,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResD,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResE,oSchnel,fTime);
  }

 SendMessageToPC(oPC,"You use the crystal's power.");
 GiveXPToCreature(oPC,150+nSpCraft+d10(2));
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
