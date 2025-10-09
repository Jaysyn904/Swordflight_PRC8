void main()
{
 object oPC=GetEnteringObject();
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"SIGNALDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==FALSE)
  {
   SpeakString("The nearby 'statues' reveal themselves to be gargoyles and attack.");
   SignalEvent(oArea,EventUserDefined(150));
  }
}
