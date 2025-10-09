void main()
{
 object oPC=GetClickingObject();
 //object oBrgo=GetObjectByTag("broadfoot001");
 //object oBrna=GetObjectByTag("broadfoot002");
 //int nAscA=GetAssociateType(oBrgo);
 //int nAscB=GetAssociateType(oBrna);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_broadfoot");

 if (nQuest < 3)
  SpeakString("It might be best to complete Brego Broadfoot's quest before proceeding.");

 else
  ExecuteScript("st_transport001",OBJECT_SELF);
}
