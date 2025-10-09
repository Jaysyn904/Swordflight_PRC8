void main()
{
 object oPC=GetPCSpeaker();
 int nGood=GetGoodEvilValue(oPC);
 int nLaw=GetLawChaosValue(oPC);
 int nEvil=100-nGood;
 int nChaos=100-nLaw;
 int nXP=GetLocalInt(OBJECT_SELF,"XPREWARD");

 //Lolth gives greater reward to elves & half-elves
 if (!GetHasFeat(FEAT_HARDINESS_VERSUS_ENCHANTMENTS,oPC))
  nXP=nXP/2;

 AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,2);
 SendMessageToPC(oPC,"You have been granted increased knowledge and competence by Lolth.");
 GiveXPToCreature(oPC,nXP);
 SendMessageToPC(oPC,"Bonus XP based on degree of chaos and evil:");
 GiveXPToCreature(oPC,nEvil+nChaos);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);

 if (nXP > 50)
  {
   SetLocalInt(OBJECT_SELF,"XPREWARD",nXP-50);
  }

 else
  {
   SetLocalInt(GetModule(),"LOLTHALTAR",TRUE);
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
