void main()
{
 object oPC=GetPCSpeaker();
 int nGood=GetGoodEvilValue(oPC);
 int nLaw=GetLawChaosValue(oPC);
 int nEvil=100-nGood;
 //int nChaos=100-nLaw;
 int nXP=GetLocalInt(OBJECT_SELF,"XPREWARD");

 //Ladaguer gives greater reward to dwarves
 if (!GetHasFeat(FEAT_STONECUNNING,oPC))
  nXP=nXP/2;

 AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,2);
 SendMessageToPC(oPC,"You have been granted increased knowledge and competence by Laduguer.");
 GiveXPToCreature(oPC,nXP);
 SendMessageToPC(oPC,"Bonus XP based on degree of Law and evil:");
 GiveXPToCreature(oPC,nEvil+nLaw);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);

 if (nXP > 50)
  {
   SetLocalInt(OBJECT_SELF,"XPREWARD",nXP-50);
  }

 SetLocalInt(GetModule(),"LADGRALTAR",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
