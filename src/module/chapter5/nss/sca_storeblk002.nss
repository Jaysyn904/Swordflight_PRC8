void main()
{
 object oPC=GetPCSpeaker();
 object oNoteA=GetNearestObjectByTag("wp_blkmrch001");
 object oNoteB=GetNearestObjectByTag("wp_blkmrch002");
 //int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");]
 int nXP=50;
 int nPal=GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
 int nAlignA=GetAlignmentGoodEvil(oPC);
 int nAlignB=GetAlignmentLawChaos(oPC);

 if (nPal > 1 && nAlignA==ALIGNMENT_GOOD && nAlignB==ALIGNMENT_LAWFUL)
  nXP=nXP+50;

 SetMapPinEnabled(oNoteA,0);
 SetMapPinEnabled(oNoteB,1);
 SetName(OBJECT_SELF,"Black Market Merchant");
 GiveXPToCreature(oPC,nXP);
 SendMessageToPC(oPC,"You realized you were dealing with a purveyor of black market goods.");
 //SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
