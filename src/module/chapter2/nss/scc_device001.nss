int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oTable=GetNearestObjectByTag("pl_zattable001");
 object oRing=GetItemPossessedBy(oPC,"arcring001");
 object oGemA=GetItemPossessedBy(oPC,"zatgem001");
 object oGemB=GetItemPossessedBy(oPC,"zatgem002");
 object oGemC=GetItemPossessedBy(oPC,"zatgem003");
 object oGemD=GetItemPossessedBy(oPC,"zatgem004");
 object oGemE=GetItemPossessedBy(oPC,"zatgem005");

 if (GetLocalInt(oTable,"ONCEDONE")==FALSE)
  return FALSE;

 if (!GetIsObjectValid(oRing))
  return FALSE;

 if (GetIsObjectValid(oGemA))
  return TRUE;

 if (GetIsObjectValid(oGemB))
  return TRUE;

 if (GetIsObjectValid(oGemC))
  return TRUE;

 if (GetIsObjectValid(oGemD))
  return TRUE;

 if (GetIsObjectValid(oGemE))
  return TRUE;

 return FALSE;
}
