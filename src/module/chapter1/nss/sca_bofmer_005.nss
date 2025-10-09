void main()
{
 object oEnc=GetNearestObjectByTag("direratenc002");
 int nDone=GetLocalInt(OBJECT_SELF,"DONEONCE");

 if (nDone==FALSE)
  {
   SpeakString("I'll follow you to the inn.");
   SetLocalInt(OBJECT_SELF,"FOLLOW",1);
   SetEncounterActive(TRUE,oEnc);
   SetLocalInt(OBJECT_SELF,"DONEONCE",TRUE);
  }
}
