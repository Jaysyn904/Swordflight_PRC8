void main()
{
 object oPC=GetPCSpeaker();
 int nGood=GetGoodEvilValue(oPC);
 int nLaw=GetLawChaosValue(oPC);
 int nEvil=100-nGood;
 int nChaos=100-nLaw;
 int nNeut;
 int nXP=GetLocalInt(OBJECT_SELF,"XPREWARD");

 if (nLaw > 50)
  nNeut=100-nLaw;

 else if (nLaw < 50)
  nNeut=100-nChaos;

 else
  nNeut=100;

 int nBonus=(nEvil*2)+(nNeut*2);

 AdjustAlignment(oPC,ALIGNMENT_EVIL,2);

 if (nLaw > 51)
  AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,2);

 else if (nLaw==51)
  AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,2);

 else if (nLaw < 49)
  AdjustAlignment(oPC,ALIGNMENT_LAWFUL,2);

 else if (nLaw==49)
  AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);

 SendMessageToPC(oPC,"You have been granted increased knowledge and competence by Shar.");
 GiveXPToCreature(oPC,nXP);
 SendMessageToPC(oPC,"Bonus XP based on degree of Evil and Neutrality:");
 GiveXPToCreature(oPC,nBonus);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);

 if (nXP > 50)
  {
   SetLocalInt(OBJECT_SELF,"XPREWARD",nXP-50);
  }

 SetLocalInt(GetModule(),"SHARALTAR",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
