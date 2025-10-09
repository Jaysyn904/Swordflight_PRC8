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
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(4),oItem);

 else
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusSpellResistance(IP_CONST_SPELLRESISTANCEBONUS_26),oItem);

 //Ability Boost
 if (nAbility==1)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_STR,2),oItem);

 else if (nAbility==2)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_DEX,2),oItem);

 else if (nAbility==3)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CON,2),oItem);

 else if (nAbility==4)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_INT,2),oItem);

 else if (nAbility==5)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_WIS,2),oItem);

 else if (nAbility==6)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyAbilityBonus(IP_CONST_ABILITY_CHA,2),oItem);

 //Skill Boost
 if (nSkill==1)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_OPEN_LOCK,3),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_DISABLE_TRAP,3),oItem);
  }

 else if (nSkill==2)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_CONCENTRATION,3),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_DISCIPLINE,3),oItem);
  }

 else if (nSkill==3)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_SPELLCRAFT,3),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_USE_MAGIC_DEVICE,3),oItem);
  }

 else if (nSkill==4)
  {
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_BLUFF,3),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_PERFORM,3),oItem);
  }

 GiveXPToCreature(oPC,50+nBonus+d6());
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
