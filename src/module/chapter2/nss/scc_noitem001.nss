//Check if PC does NOT have an item whose string is stored on NPC Speaker
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sItem);

 if (GetIsObjectValid(oItem))
  return FALSE;

 return TRUE;
}
