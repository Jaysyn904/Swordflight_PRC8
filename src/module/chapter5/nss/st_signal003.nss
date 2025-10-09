void main()
{
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"SIGNALDONE");

 if (nDone==FALSE)
  {
   SpeakString("Some of the piles of bones, metal parts and rocks about form themselves into golems.");
   SignalEvent(oArea,EventUserDefined(150));
  }
}
