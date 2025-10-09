//1 hour=360.0
void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");
 effect eImmA=SupernaturalEffect(EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,15));
 effect eResA=SupernaturalEffect(EffectDamageResistance(DAMAGE_TYPE_FIRE,3));
 float fTime=2160.0;
 int nSpCraft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 int nUMD=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC);
 int nBonus;
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

 if (nSpCraft >= nUMD)
  nBonus=nSpCraft;

 else
  nBonus=nUMD;

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmA,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResA,oPC,fTime);

 if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmA,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResA,oZar,fTime);
  }

 if (GetAssociateType(oGar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oGar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmA,oGar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eResA,oGar,fTime);
  }

 SendMessageToPC(oPC,"You use the power of this device.");
 GiveXPToCreature(oPC,150+nBonus+d10(2));
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
