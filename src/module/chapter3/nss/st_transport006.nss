void main()
{
 object oPC=GetClickingObject();
 string sTrans=GetLocalString(OBJECT_SELF,"MYCONV");
 object oTrans=GetNearestObjectByTag(sTrans);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zorak");

 if (nQuest < 3)
  FloatingTextStringOnCreature("It is probably best to deal with Zorak before moving on.",oPC);

 else
  AssignCommand(oTrans,ActionStartConversation(oPC));
}
