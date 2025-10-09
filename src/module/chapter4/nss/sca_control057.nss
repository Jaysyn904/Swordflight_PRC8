void main()
{
 object oPC=GetPCSpeaker();
 int nXP=91+d8();
 object oArea=GetObjectByTag("ar_mflayer008");
 int nCount=GetLocalInt(oArea,"MFDEVICECOUNT")+1;
 float fRnd=IntToFloat(Random(359)+1);
 float fTime=1080.0+fRnd;
 effect eVisA=EffectVisualEffect(VFX_IMP_HOLY_AID);
 effect eVisB=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 effect eWis=EffectAbilityIncrease(ABILITY_WISDOM,2);
 effect eCha=EffectAbilityIncrease(ABILITY_CHARISMA,2);
 effect eStr=EffectAbilityIncrease(ABILITY_STRENGTH,2);
 effect eDex=EffectAbilityIncrease(ABILITY_DEXTERITY,2);
 effect eAB=EffectAttackIncrease(2);
 effect eDmg=EffectDamageIncrease(2,DAMAGE_TYPE_POSITIVE);
 effect eAC=EffectACIncrease(2);
 effect eSave=EffectSavingThrowIncrease(SAVING_THROW_ALL,2);
 effect eHP=EffectTemporaryHitpoints(150);
 int nHeal=GetMaxHitPoints(oPC)-GetCurrentHitPoints(oPC);

 if (nHeal < 1)
  nHeal=1;

 effect eHeal=EffectHeal(nHeal);

 if (nCount==1)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eWis,oPC,fTime);
  }

 else if (nCount==2)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eCha,oPC,fTime);
  }

 else if (nCount==3)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eStr,oPC,fTime);
  }

 else if (nCount==4)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDex,oPC,fTime);
  }

 else if (nCount==5)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eAB,oPC,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDmg,oPC,fTime);
  }

 else if (nCount==6)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eAC,oPC,fTime);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eSave,oPC,fTime);
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oPC);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eHP,oPC,fTime);
  }



 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oPC);
 SetLocalInt(oArea,"MFDEVICECOUNT",nCount);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
