void main()
{
 object oDerro=GetNearestObjectByTag("derro101");
 int nDone=GetLocalInt(OBJECT_SELF,"SPEAKDONE");

 if (nDone==FALSE && !GetIsDead(oDerro))
  {
   AssignCommand(oDerro,SpeakString("No! Get away from my crystals!"));
   SetLocalInt(OBJECT_SELF,"SPEAKDONE",TRUE);
  }
}
