void main()
{
 object oPC=GetClickingObject();
 object oBrgo=GetObjectByTag("broadfoot001");
 object oBrna=GetObjectByTag("broadfoot002");
 int nAscA=GetAssociateType(oBrgo);
 int nAscB=GetAssociateType(oBrna);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_broadfoot");

 //if (nQuest==2)
  //ExecuteScript("nw_g0_transition",OBJECT_SELF);

 if (nQuest==2 && nAscB != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Brena with you before proceeding.");

 else if (nQuest==2 && nAscA != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Brego with you before proceeding.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
