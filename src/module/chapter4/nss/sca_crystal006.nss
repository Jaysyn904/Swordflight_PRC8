//1 hour=360.0
void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oSchnel=GetObjectByTag("schnella001");
 effect eCon=SupernaturalEffect(EffectAbilityIncrease(ABILITY_CONSTITUTION,3));
 effect eReg=SupernaturalEffect(EffectRegenerate(1,6.0));
 float fTime=4320.0;
 int nSpCraft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eCon,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eReg,oPC,fTime);

 if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eCon,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eReg,oZar,fTime);
  }

 if (GetAssociateType(oSchnel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSchnel);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eCon,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eReg,oSchnel,fTime);
  }

 SendMessageToPC(oPC,"The crystal's power is used.");
 GiveXPToCreature(oPC,75+nSpCraft+d10(2));
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
