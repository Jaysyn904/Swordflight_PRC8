void main()
{
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==FALSE)
  {
   SpeakString("The wardstone you found earlier opens the door.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
