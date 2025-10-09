int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oGund=GetObjectByTag("gund001");
 object oStone=GetItemPossessedBy(oGund,"gobrecall001");

 if (GetIsObjectValid(oStone))
  return FALSE;

 return TRUE;
}
