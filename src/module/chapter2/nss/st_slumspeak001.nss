void main()
{
 object oCmnr=GetObjectByTag("commoner605");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 AssignCommand(oCmnr,SpeakString("Help! Can anyone hear me? I'm trapped down here."));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
