void main()
{
 object oPC=GetPCSpeaker();
 int nSkill=GetSkillRank(SKILL_CRAFT_WEAPON,oPC,TRUE);
 int nBonus=nSkill*2;
 object oItem;

 oItem=CreateItemOnObject("dwarfhammer001",oPC);

 /*if ((d10()+nBonus) > 25)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMassiveCritical(IP_CONST_DAMAGEBONUS_1d6),oItem);

 else*/
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMassiveCritical(IP_CONST_DAMAGEBONUS_1d4),oItem);

 GiveXPToCreature(oPC,25+nBonus+d6());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
