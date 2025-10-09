void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_zemquin");
 location lSpwnA=GetLocation(GetNearestObjectByTag("wp_swrtrack001"));
 location lSpwnB=GetLocation(GetNearestObjectByTag("wp_swrtrack002"));
 location lSpwnC=GetLocation(GetNearestObjectByTag("wp_swrtrack003"));
 location lSpwnD=GetLocation(GetNearestObjectByTag("wp_swrtrack004"));
 location lSpwnE=GetLocation(GetNearestObjectByTag("wp_swrtrack005"));
 location lSpwnF=GetLocation(GetNearestObjectByTag("wp_swrtrack006"));
 location lSpwnG=GetLocation(GetNearestObjectByTag("wp_swrtrack007"));
 location lSpwnH=GetLocation(GetNearestObjectByTag("wp_swrtrack008"));
 object oNote=GetNearestObjectByTag("wp_swrtrack009");
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 50;
 int nReward=nXP-nPenalty;
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nReward < 25)
  {
   nXP=25;
  }

 SetLocalInt(OBJECT_SELF,"FIX",TRUE);
 SetMapPinEnabled(oNote,1);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trashstat001",lSpwnA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lSpwnB);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trashstat001",lSpwnC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lSpwnD);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trashstat001",lSpwnE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lSpwnF);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trashstat001",lSpwnG);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_trackstat001",lSpwnH);
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
