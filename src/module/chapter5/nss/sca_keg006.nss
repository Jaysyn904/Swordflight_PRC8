void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_IMP_HOLY_AID);
 effect eImm=SupernaturalEffect(EffectImmunity(IMMUNITY_TYPE_MIND_SPELLS));
 int nMod=GetAbilityModifier(ABILITY_CONSTITUTION,oPC);
 int nXP=160+d10()+(nMod*5);
 /*int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=300-nPenalty;

 if (nXP < 25)
  {
   nXP=25;
  }*/

 //AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_DRINK));
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImm,oPC,1080.0);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 GiveXPToCreature(oPC,nXP);
 //SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
