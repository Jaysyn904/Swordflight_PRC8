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
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(5),oItem);

 else
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusSpellResistance(IP_CONST_SPELLRESISTANCEBONUS_30),oItem);

 //Ability Boost
 if (nAbility==1)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,3),oItem);

 else if (nAbility==2)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_DEX,3),oItem);

 else if (nAbility==3)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CON,3),oItem);

 else if (nAbility==4)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_INT,3),oItem);

 else if (nAbility==5)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,3),oItem);

 else if (nAbility==6)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,3),oItem);

 //Skill Boost
 if (nSkill==1)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_OPEN_LOCK,4),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_DISABLE_TRAP,4),oItem);
  }

 else if (nSkill==2)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_CONCENTRATION,4),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_DISCIPLINE,4),oItem);
  }

 else if (nSkill==3)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_SPELLCRAFT,4),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_USE_MAGIC_DEVICE,4),oItem);
  }

 else if (nSkill==4)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_BLUFF,4),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_PERFORM,4),oItem);
  }

 GiveXPToCreature(oPC,75+nBonus+d6());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
