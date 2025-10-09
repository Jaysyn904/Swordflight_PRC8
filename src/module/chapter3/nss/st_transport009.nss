void main()
{
 object oPC=GetClickingObject();
 string sTrans=GetLocalString(OBJECT_SELF,"MYCONV");
 object oTrans=GetNearestObjectByTag(sTrans);
 object oMod=GetModule();
 object oBrgo=GetObjectByTag("broadfoot001");
 object oBrna=GetObjectByTag("broadfoot002");
 int nAscA=GetAssociateType(oBrgo);
 int nAscB=GetAssociateType(oBrna);

 if (GetLocalInt(oMod,"DWARFBOOKQUEST") > 0)
  SpeakString("Paths lead off from here in many directions, but the goal of your quest is to the west.");


 else if (GetLocalInt(oMod,"GNOMEBOOKQUEST") > 0)
  SpeakString("Paths lead off from here in many directions, but the goal of your quest is to the north.");

 else if (nAscA != ASSOCIATE_TYPE_HENCHMAN || nAscB != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Brego and Brena with you when going this way.");

 else
  AssignCommand(oTrans,ActionStartConversation(oPC));
}
