void main()
{
 object oZar=GetObjectByTag("zarala001");
 int nAsc=GetAssociateType(oZar);

 if (nAsc != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when you enter here.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
