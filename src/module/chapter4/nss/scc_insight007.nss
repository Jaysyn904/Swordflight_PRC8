int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWis=GetAbilityModifier(ABILITY_WISDOM,oPC);
 int nInt=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC);
 int nScore=nWis+nInt;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return FALSE;

 if (nScore > 3)
  return TRUE;

 return FALSE;
}
