void main()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);
 object oBatA=GetObjectByTag("bat101");
 object oBatB=GetObjectByTag("bat102");
 object oBatC=GetObjectByTag("bat103");
 object oBatD=GetObjectByTag("bat104");
 object oBatE=GetObjectByTag("bat105");
 object oBatF=GetObjectByTag("bat106");
 object oBatG=GetObjectByTag("bat107");
 object oBatH=GetObjectByTag("bat108");
 object oBatI=GetObjectByTag("bat109");

 if (nAlignA==50 && nAlignB==50)
  {
   GiveXPToCreature(oPC,10);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly neutral alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_NEUTRAL,1);
 GiveXPToCreature(oPC,200);
 AssignCommand(oBatA,ActionMoveAwayFromObject(oPC,TRUE,6.0));
 AssignCommand(oBatB,ActionMoveAwayFromObject(oPC,TRUE,6.0));
 AssignCommand(oBatC,ActionMoveAwayFromObject(oPC,TRUE,6.0));
 AssignCommand(oBatD,ActionMoveAwayFromObject(oPC,TRUE,6.0));
 AssignCommand(oBatE,ActionMoveAwayFromObject(oPC,TRUE,6.0));
 AssignCommand(oBatF,ActionMoveAwayFromObject(oPC,TRUE,6.0));
 AssignCommand(oBatG,ActionMoveAwayFromObject(oPC,TRUE,6.0));
 AssignCommand(oBatH,ActionMoveAwayFromObject(oPC,TRUE,6.0));
 AssignCommand(oBatI,ActionMoveAwayFromObject(oPC,TRUE,6.0));
 DestroyObject(oBatA,5.0);
 DestroyObject(oBatB,5.0);
 DestroyObject(oBatC,5.0);
 DestroyObject(oBatD,5.0);
 DestroyObject(oBatE,5.0);
 DestroyObject(oBatF,5.0);
 DestroyObject(oBatG,5.0);
 DestroyObject(oBatH,5.0);
 DestroyObject(oBatI,5.0);
}
