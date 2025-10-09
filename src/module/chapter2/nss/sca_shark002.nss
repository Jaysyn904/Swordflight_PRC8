void main()
{
 object oPC=GetPCSpeaker();
 object oSharkA=GetObjectByTag("shark101");
 object oSharkB=GetObjectByTag("shark102");
 object oSharkC=GetObjectByTag("shark103");
 object oSharkD=GetObjectByTag("shark104");
 object oSharkE=GetObjectByTag("shark105");
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);

 if (nAlignA==50 && nAlignB==50)
  {
   GiveXPToCreature(oPC,10);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly neutral alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_NEUTRAL,1);
 GiveXPToCreature(oPC,275);
 AssignCommand(oSharkA,ActionMoveAwayFromObject(oPC,TRUE,25.0));
 AssignCommand(oSharkB,ActionMoveAwayFromObject(oPC,TRUE,25.0));
 AssignCommand(oSharkC,ActionMoveAwayFromObject(oPC,TRUE,25.0));
 AssignCommand(oSharkD,ActionMoveAwayFromObject(oPC,TRUE,25.0));
 AssignCommand(oSharkE,ActionMoveAwayFromObject(oPC,TRUE,25.0));
 DestroyObject(oSharkA,5.0);
 DestroyObject(oSharkB,5.0);
 DestroyObject(oSharkC,5.0);
 DestroyObject(oSharkD,5.0);
 DestroyObject(oSharkE,5.0);
}
