//Check if PC has a particular item + Insight check (positive)
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sTag);
 int nWis=GetAbilityModifier(ABILITY_WISDOM,oPC);
 int nInt=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC);
 int nScore=nWis+nInt;

 if (nScore < 1)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
