void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 object oJalk=GetObjectByTag("jalkesi001");
 int nAscA=GetAssociateType(oZar);
 int nAscB=GetAssociateType(oJalk);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_yuanti");

 if (nQuest==8)
  ExecuteScript("nw_g0_transition",OBJECT_SELF);

 else if (nAscB != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Jalkesi with you when you enter here.");

 else if (nAscA != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when you enter here.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
