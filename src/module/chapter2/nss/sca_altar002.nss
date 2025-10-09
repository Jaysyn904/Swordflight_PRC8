void main()
{
 object oPC=GetPCSpeaker();
 int nGood=GetGoodEvilValue(oPC);
 int nLaw=GetLawChaosValue(oPC);
 int nXP=GetLocalInt(OBJECT_SELF,"XPREWARD");

 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);
 SendMessageToPC(oPC,"You have been granted increased knowledge and competence by Tyr.");
 GiveXPToCreature(oPC,nXP);
 SendMessageToPC(oPC,"Bonus XP based on degree of goodness and lawfulness:");
 GiveXPToCreature(oPC,nGood+nLaw);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);

 if (nXP > 50)
  {
   SetLocalInt(OBJECT_SELF,"XPREWARD",nXP-50);
  }

 SetLocalInt(GetModule(),"TYRALTAR",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
