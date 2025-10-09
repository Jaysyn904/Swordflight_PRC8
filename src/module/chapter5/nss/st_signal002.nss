void main()
{
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(OBJECT_SELF,"SIGNALDONE");

 if (nDone==FALSE)
  {
   SpeakString("Some of the corpses lying nearby rise up, revealing themselves as monstrous undead.");
   SignalEvent(oArea,EventUserDefined(160));
  }
}
