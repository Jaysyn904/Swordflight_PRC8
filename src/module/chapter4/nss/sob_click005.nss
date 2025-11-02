void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 int nAsc=GetAssociateType(oZar);
 int nDone=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nAsc != ASSOCIATE_TYPE_HENCHMAN && nDone < 1)
  SpeakString("You should make sure to have Zarala with you before proceeding.");

 else if (nDone < 1)
  {
   ActionStartConversation(oPC);
  }

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
