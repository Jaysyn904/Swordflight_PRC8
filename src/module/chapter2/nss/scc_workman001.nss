int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHammer=GetItemPossessedBy(oPC,"simplehammer001");
 object oChisel=GetItemPossessedBy(oPC,"chisel001");

 if (!GetIsObjectValid(oHammer))
  return FALSE;

 if (!GetIsObjectValid(oChisel))
  return FALSE;

 return TRUE;
}
