void main()
{
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"SIGNALDONE");

 if (nDone==FALSE)
  {
   SpeakString("Piles of bones lying in the muck form themselves into undead monstrosities.");
   SignalEvent(oArea,EventUserDefined(150));
  }
}
