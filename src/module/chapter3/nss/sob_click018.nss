void main()
{
 object oArea=GetArea(OBJECT_SELF);
 int nCount=GetLocalInt(oArea,"DEATHCOUNT");

 if (nCount < 3)
  SpeakString("It might be best to deal with the vampires in the center of the village before exploring further.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
