void main()
{
 object oPC=GetLastKiller();
 int nAsc=GetAssociateType(oPC);

 if (nAsc != ASSOCIATE_TYPE_NONE)
     {
      oPC=GetMaster(oPC);
     }

 int nBonus=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 int nLevel=GetHitDice(oPC);
 int nAdjust=d4();
 int nDC=(nAdjust+nLevel+10);
 int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC);
 int nXP=100+nBonus+d10()+(nUmd/3);

 SendMessageToPC(oPC,"This magical object, aiding the werewolves by infusing wolves in the region with strange magic, has been destroyed.");
 GiveXPToCreature(oPC,150);

 if ((d20()+nBonus) >= nDC)
  {
   SendMessageToPC(oPC,"[Spellcraft: Success] Observing the strange magic employed by this pillar has improved your own understanding of the arts involved.");
   GiveXPToCreature(oPC,nXP);
  }
}
