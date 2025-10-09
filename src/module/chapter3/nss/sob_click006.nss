void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 int nAscA=GetAssociateType(oZar);
 object oJalk=GetObjectByTag("jalkesi001");
 int nAscB=GetAssociateType(oJalk);

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_yuanti") > 6)
  SpeakString("The portal has become too unstable to use.");

 else if (nAscB != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Jalkesi with you when you enter here.");

 else if (nAscA != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when you enter here.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
