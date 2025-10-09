void main()
{
 object oPC=GetPCSpeaker();
 int nLore=GetSkillRank(SKILL_LORE,oPC);
 int nXP=125+(nLore*6)+d10();

 SendMessageToPC(oPC,"You have uncovered a rare piece of lore.");
 GiveXPToCreature(oPC,nXP);
}
