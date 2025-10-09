void main()
{
 object oPC=GetPCSpeaker();
 int nGood=GetGoodEvilValue(oPC);
 int nLaw=GetLawChaosValue(oPC);
 int nChaos=100-nLaw;
 int nXP=GetLocalInt(OBJECT_SELF,"XPREWARD");

 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
 SendMessageToPC(oPC,"You have been granted increased knowledge and competence by Selune.");
 GiveXPToCreature(oPC,nXP);
 SendMessageToPC(oPC,"Bonus XP based on degree of goodness and chaos:");
 GiveXPToCreature(oPC,nGood+nChaos);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);

 if (nXP > 50)
  {
   SetLocalInt(OBJECT_SELF,"XPREWARD",nXP-50);
  }

 SetLocalInt(GetModule(),"SELUNEALTAR",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
