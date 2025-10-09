//Script for declining potential extra rewards.
//Extra bonus if good and have conversation skills (i.e., a reasonable chance of actually getting an extra reward).
void main()
{
 object oPC = GetPCSpeaker();
 int nAlign=GetGoodEvilValue(oPC);
 int nPer=GetSkillRank(SKILL_PERSUADE,oPC,TRUE);
 int nBlf=GetSkillRank(SKILL_BLUFF,oPC,TRUE);
 int nItd=GetSkillRank(SKILL_INTIMIDATE,oPC,TRUE);
 int nCha=GetAbilityModifier(ABILITY_CHARISMA,oPC);
 int nSkill=nPer+nBlf+nItd+nCha;

 if (nSkill < 2)
  nSkill=2;

 if (nAlign==100)
  {
   GiveXPToCreature(oPC,3+(nSkill/2));
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly good alignment and declining rewards one had potential to win (based on extent of conversational skills).");
  }

 else if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
  {
   GiveXPToCreature(oPC,nSkill/2);
   SendMessageToPC(oPC,"XP Boost for declining rewards one had potential to win (based on extent of conversational skills).");
  }

 AdjustAlignment(oPC,ALIGNMENT_GOOD,1);
}
