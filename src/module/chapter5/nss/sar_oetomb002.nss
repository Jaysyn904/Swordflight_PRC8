void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 object oChest=GetObjectByTag("pl_tombb001");

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oArea,"PCHERE",TRUE);
 DelayCommand(10.0,ExecuteScript("s_penalty002",oArea));

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gorzhunB") < 1)
  {
   AddJournalQuestEntry("j_gorzhunB",1,oPC);

   if (GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC) > 0 && GetSkillRank(SKILL_ANIMAL_EMPATHY,oPC,TRUE) < 1)
    CreateItemOnObject("forestchain002",oChest);
  }
}
