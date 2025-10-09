void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC,TRUE);
 int nSpcft=GetSkillRank(SKILL_SPELLCRAFT,oPC,TRUE);
 int nXP=(nUmd*6)+(nSpcft*12)+(1000/nLevel)+d6(3);

 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
}
