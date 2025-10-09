void main()
{
 object oPC=GetPCSpeaker();
 int nSkill=GetSkillRank(SKILL_CRAFT_ARMOR,oPC,TRUE);
 int nBonus=nSkill*2;

 CreateItemOnObject("vitalshield001",oPC);
 GiveXPToCreature(oPC,60+nBonus+d6());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
