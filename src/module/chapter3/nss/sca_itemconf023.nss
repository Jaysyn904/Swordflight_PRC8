void main()
{
 object oPC=GetPCSpeaker();
 int nSkill=GetSkillRank(SKILL_CRAFT_WEAPON,oPC,TRUE);
 int nBonus=nSkill*2;
 object oItem;

 oItem=CreateItemOnObject("dwarfhammer001",oPC);

 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyKeen(),oItem);
 GiveXPToCreature(oPC,75+nBonus+d6());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
