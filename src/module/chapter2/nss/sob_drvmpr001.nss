void main()
{
 object oArea=GetArea(OBJECT_SELF);
 int nCount=GetLocalInt(oArea,"VCOUNT");

 if (nCount < 6)
  SpeakString("Not all of the vampire monks have been finally slain. It would be foolish to push further while such a threat remains in your rear.");

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
