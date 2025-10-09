void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_raythan");
 object oBag=GetItemPossessedBy(OBJECT_SELF,"debtbag001");
 int nAlign=GetLawChaosValue(oPC);

 DestroyObject(oBag);
 GiveGoldToCreature(oPC,3500);
 GiveXPToCreature(oPC,nXP*2);

 if (nAlign==0)
  {
   GiveXPToCreature(oPC,15);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,3);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
