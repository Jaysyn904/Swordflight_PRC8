void main()
{
 object oPC=GetPCSpeaker();
 int nSkill=GetSkillRank(SKILL_CRAFT_WEAPON,oPC,TRUE);
 int nBonus=nSkill*2;

 CreateItemOnObject("efcraftlflail001",oPC);
 GiveXPToCreature(oPC,50+nBonus+d6());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
