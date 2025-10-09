void main()
{
 object oNierva=GetObjectByTag("nierva001");
 int nAsc=GetAssociateType(oNierva);

 if (nAsc != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should be sure to have Nierva with you before proceeding.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
