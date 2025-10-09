void main()
{
 object oPC=GetPCSpeaker();
 int nSkill=GetSkillRank(SKILL_CRAFT_ARMOR,oPC,TRUE);
 int nBonus=nSkill*2;
 object oItem;

 oItem=CreateItemOnObject("dwarfarmor001",oPC);

 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,1),oItem);
 GiveXPToCreature(oPC,25+nBonus+d6());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
