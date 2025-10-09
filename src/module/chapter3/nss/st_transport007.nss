void main()
{
 object oPC=GetClickingObject();
 string sTrans=GetLocalString(OBJECT_SELF,"MYCONV");
 object oTrans=GetNearestObjectByTag(sTrans);
 object oMod=GetModule();

 if (GetLocalInt(oMod,"GNOMEBOOKQUEST") > 0)
  SpeakString("Paths lead off from here in many directions, but the goal of your quest is to the north.");


 else if (GetLocalInt(oMod,"HALFLINGBOOKQUEST") > 0)
  SpeakString("Paths lead off from here in many directions, but the goal of your quest is to the east.");

 else
  AssignCommand(oTrans,ActionStartConversation(oPC));
}
