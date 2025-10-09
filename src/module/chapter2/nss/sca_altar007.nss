void main()
{
 object oPC=GetPCSpeaker();
 int nGood=GetGoodEvilValue(oPC);
 int nLaw=GetLawChaosValue(oPC);
 int nXPA;
 int nXPB;

 if (nGood >= 50)
  {
   nXPA=100-nGood;
  }

 else if (nGood < 50)
  {
   nXPA=(nGood-100)+100;
  }

 if (nLaw >= 50)
  {
   nXPB=100-nLaw;
  }

 else if (nLaw < 50)
  {
   nXPB=(nLaw-100)+100;
  }

 int nXP=nXPA+nXPB;

 AdjustAlignment(oPC,ALIGNMENT_NEUTRAL,1);
 SendMessageToPC(oPC,"You have been granted increased knowledge and competence by Silvanus.");
 GiveXPToCreature(oPC,300);
 SendMessageToPC(oPC,"Bonus XP based on extent of neutrality:");
 GiveXPToCreature(oPC,nXP*2);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
