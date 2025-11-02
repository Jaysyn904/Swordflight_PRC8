//1 hour=360.0
void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oSchnel=GetObjectByTag("schnella001");
 effect eImm=SupernaturalEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,25));
 effect eRes=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_FIRE,5));
 float fTime=2160.0;
 int nSpCraft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImm,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eRes,oPC,fTime);

 if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImm,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eRes,oZar,fTime);
  }

 if (GetAssociateType(oSchnel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSchnel);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImm,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eRes,oSchnel,fTime);
  }

 SendMessageToPC(oPC,"You use the crystal's power.");
 GiveXPToCreature(oPC,150+nSpCraft+d10(2));
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
