void main()
{
 object oPC=GetPCSpeaker();
 object oAnvil=GetNearestObjectByTag("anvil001");
 int nJournal=GetJournalQuestExperience("j_anvil");
 int nSmith=GetLocalInt(OBJECT_SELF,"SMITHING");
 int nCraft=GetSkillRank(SKILL_CRAFT_WEAPON,oPC)+GetSkillRank(SKILL_CRAFT_ARMOR,oPC);

 if (nCraft < 1)
  nCraft=1;

 int nGold=(nCraft*10)+100;
 int nXP=(nCraft*5)+(nJournal/2)+d10(2);

 BlackScreen(oPC);
 ActionPauseConversation();

 if (nSmith==2)
  {
   SetLocalInt(oAnvil,"UPGRADE",0);
   SetLocalInt(oAnvil,"AMMOMADE",0);
  }

 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,nXP);
 SetTime(GetTimeHour()+4,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 SetLocalInt(OBJECT_SELF,"SMITHING",nSmith+1);
 DelayCommand(3.0,FadeFromBlack(oPC,FADE_SPEED_SLOW));
 DelayCommand(3.0,ActionResumeConversation());
}
