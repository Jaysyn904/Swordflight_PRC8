void main()
{
 //object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 int nAsc=GetAssociateType(oZar);
 object oMod=GetModule();
 int nZar=GetLocalInt(oMod,"ZARALA");

 if (nZar==TRUE && nAsc != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should speak to Zarala before proceeding.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
