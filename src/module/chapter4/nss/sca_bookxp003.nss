void main()
{
 object oPC=GetPCSpeaker();
 int nSpcft=GetSkillRank(SKILL_SPELLCRAFT,oPC,TRUE);
 int nHeal=GetSkillRank(SKILL_HEAL,oPC,TRUE);
 int nInt=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC);

 if (nInt < 1)
  nInt=0;

 int nXP=50+(nHeal*4)+(nSpcft*3)+(nInt*5)+d10();

 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
}
