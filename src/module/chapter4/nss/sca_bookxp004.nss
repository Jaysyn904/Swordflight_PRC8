void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nLore=GetSkillRank(SKILL_LORE,oPC,TRUE);
 int nXP=22000+(nLore*5)+d100(5);
 int nReward=nXP/nLevel;

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
}
