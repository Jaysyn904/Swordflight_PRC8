void main()
{
 object oPC=GetPCSpeaker();
 int nSpCraft=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 int nXP=150+nSpCraft+d10(2);

 GiveXPToCreature(oPC,nXP);
 CreateItemOnObject("crystalmagic001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
