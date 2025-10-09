void main()
{
 object oPC=GetPCSpeaker();
 int nGood=GetGoodEvilValue(oPC);
 int nEvil=100-nGood;
 int nXP=GetLocalInt(OBJECT_SELF,"XPREWARD");

 AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
 SendMessageToPC(oPC,"You have been granted increased knowledge and competence by Shar.");
 GiveXPToCreature(oPC,nXP);
 SendMessageToPC(oPC,"Bonus XP based on degree of evil:");
 GiveXPToCreature(oPC,nEvil*2);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);

 if (nXP > 50)
  {
   SetLocalInt(OBJECT_SELF,"XPREWARD",nXP-50);
  }

 SetLocalInt(GetModule(),"SHARALTAR",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
