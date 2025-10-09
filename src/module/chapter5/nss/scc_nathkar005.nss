int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nWis=GetAbilityModifier(ABILITY_WISDOM,oPC);
 int nInt=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC);
 int nScore=nWis+nInt;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE3");

 if (nAlign==ALIGNMENT_EVIL)
  return FALSE;

 //if (nScore < 1)
  //return FALSE;

 if (nDone==TRUE)
  return TRUE;

 return FALSE;
}
