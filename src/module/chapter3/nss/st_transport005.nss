void main()
{
 object oPC=GetClickingObject();
 string sTrans=GetLocalString(OBJECT_SELF,"MYCONV");
 object oTrans=GetNearestObjectByTag(sTrans);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dryad");

 if (nQuest < 4)
  FloatingTextStringOnCreature("Perhaps you should explore this area more thoroughly before moving on.",oPC);

 else
  AssignCommand(oTrans,ActionStartConversation(oPC));
}
