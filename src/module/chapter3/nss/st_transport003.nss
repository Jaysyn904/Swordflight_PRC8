void main()
{
 object oPC=GetClickingObject();
 string sTrans=GetLocalString(OBJECT_SELF,"MYCONV");
 object oTrans=GetNearestObjectByTag(sTrans);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ogredungeon");

 if (nQuest < 6)
  FloatingTextStringOnCreature("Perhaps you should complete your quests in this region before moving on.",oPC);

 else if (nQuest < 7)
  FloatingTextStringOnCreature("Perhaps you should speak with Korzob before moving on.",oPC);

 else
  AssignCommand(oTrans,ActionStartConversation(oPC));
}
