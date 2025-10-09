void main()
{
 object oPC=GetPCSpeaker();
 effect eVisA=EffectVisualEffect(VFX_IMP_HOLY_AID);
 effect eVisB=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 effect eBoostA;
 effect eBoostB;
 string sMessage;
 int nRnd=d2();
 float fTime=2160.0;
 int nXP=101+Random(25);

 if (nRnd==2)
  {
   eBoostA=EffectAbilityIncrease(ABILITY_CONSTITUTION,2);
   eBoostB=EffectRegenerate(1,6.0);
   sMessage="Your constitution has been boosted, and you have gained powers of regeneration - both effects presumably temporary.";
  }

 else
  {
   eBoostA=EffectAbilityIncrease(ABILITY_INTELLIGENCE,2);
   eBoostB=EffectImmunity(IMMUNITY_TYPE_MIND_SPELLS);
   sMessage="Your intelligence has been boosted, and you have gained immunity to mind-affecting spells - both effects presumably temporary.";
  }

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostA,oPC,fTime);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBoostB,oPC,fTime);
 SendMessageToPC(oPC,sMessage);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
