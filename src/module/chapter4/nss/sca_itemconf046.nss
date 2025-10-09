void main()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetSkillRank(SKILL_CRAFT_ARMOR,oPC,TRUE)*2;
 object oItem;
 int nArmor=GetLocalInt(OBJECT_SELF,"ARMORSPELL");
 int nAbility=GetLocalInt(OBJECT_SELF,"ABILITYBOOST");
 int nSkill=GetLocalInt(OBJECT_SELF,"SKILLBOOST");

 oItem=CreateItemOnObject("bracercft001",oPC);

 //Armor Boost
 if (nArmor==1)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(1),oItem);

 else
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusSpellResistance(IP_CONST_SPELLRESISTANCEBONUS_16),oItem);

 //Ability Boost
 if (nAbility==1)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,1),oItem);

 else if (nAbility==2)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_DEX,1),oItem);

 else if (nAbility==3)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CON,1),oItem);

 else if (nAbility==4)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_INT,1),oItem);

 else if (nAbility==5)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,1),oItem);

 else if (nAbility==6)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,1),oItem);

 //Skill Boost
 if (nSkill==1)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_OPEN_LOCK,2),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_DISABLE_TRAP,2),oItem);
  }

 else if (nSkill==2)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_CONCENTRATION,2),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_DISCIPLINE,2),oItem);
  }

 else if (nSkill==3)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_SPELLCRAFT,2),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_USE_MAGIC_DEVICE,2),oItem);
  }

 else if (nSkill==4)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_BLUFF,2),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_PERFORM,2),oItem);
  }

 GiveXPToCreature(oPC,25+nBonus+d6());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
