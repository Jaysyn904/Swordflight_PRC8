void main()
{
 object oHench=GetObjectByTag("broadfoot001");
 int nAsc=GetAssociateType(oHench);

 if (nAsc != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You are not aware of any particular reason to travel in this direction, but perhaps speaking to someone in the area would change that.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
