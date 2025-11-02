void main()
{
 object oPC=GetFirstPC();
 location lJumpA=GetLocation(GetObjectByTag("wp_hellfort001"));
 location lJumpB=GetLocation(GetObjectByTag("wp_dr_udarkd001"));
 object oArea=GetArea(GetObjectByTag("wp_zekcut016"));
 int nDone=GetLocalInt(oArea,"CUTDONE");
 int nQuestA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_escapeA");
 int nQuestB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_escapeB");
 int nLevel=GetHitDice(oPC);
 int nXP=9000/nLevel;

 if (nDone==2)
  return;

 if (nQuestA==2)
  AssignCommand(oPC,JumpToLocation(lJumpA));

 else
  AssignCommand(oPC,JumpToLocation(lJumpB));

 SendMessageToPC(oPC,"You have begun your journey to the surface.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(oArea,"CUTDONE",2);
}
