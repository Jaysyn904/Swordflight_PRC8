void main()
{
 object oPC=GetClickingObject();
 string sTrans=GetLocalString(OBJECT_SELF,"MYCONV");
 object oTrans=GetNearestObjectByTag(sTrans);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ogredungeon");

 if (nQuest < 3)
  FloatingTextStringOnCreature("Perhaps you should explore to the east before moving on.",oPC);

 else
  AssignCommand(oTrans,ActionStartConversation(oPC));
}
