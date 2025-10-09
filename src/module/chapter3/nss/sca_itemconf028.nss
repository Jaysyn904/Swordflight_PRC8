void main()
{
 object oPC=GetPCSpeaker();
 int nSkill=GetSkillRank(SKILL_CRAFT_WEAPON,oPC,TRUE);
 int nBonus=nSkill*2;
 //object oItem;

 if (nBonus < 0)
  nBonus=0;

 CreateItemOnObject("dwarfhammer002",oPC);
 GiveXPToCreature(oPC,5+nBonus+d6());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
