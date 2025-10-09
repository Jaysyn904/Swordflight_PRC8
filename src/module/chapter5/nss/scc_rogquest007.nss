int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oPieceA=GetItemPossessedBy(oPC,"rqpiece001");
 object oPieceB=GetItemPossessedBy(oPC,"rqpiece002");

 if (GetIsObjectValid(oPieceA))
  return TRUE;

 if (GetIsObjectValid(oPieceB))
  return TRUE;

 return FALSE;
}
