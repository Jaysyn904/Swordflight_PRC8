//1 hour=360.0
void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oSchnel=GetObjectByTag("schnella001");
 effect eImmA=SupernaturalEffect(EffectImmunity(IMMUNITY_TYPE_DEATH));
 effect eImmB=SupernaturalEffect(EffectImmunity(IMMUNITY_TYPE_MIND_SPELLS));
 effect eSave=SupernaturalEffect(EffectSavingThrowIncrease(SAVING_THROW_ALL,1));
 float fTime=4320.0;
 int nSpCraft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmA,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmB,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSave,oPC,fTime);

 if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oZar);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmA,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmB,oZar,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSave,oZar,fTime);
  }

 if (GetAssociateType(oSchnel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSchnel);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmA,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmB,oSchnel,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSave,oSchnel,fTime);
  }

 SendMessageToPC(oPC,"You use the crystal's power.");
 GiveXPToCreature(oPC,150+nSpCraft+d10(2));
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
