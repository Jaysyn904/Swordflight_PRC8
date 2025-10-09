void main()
{
 object oEnter=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 if (GetTag(oEnter) != "schnella001")
  return;

 if (nDone==TRUE)
  return;

 AssignCommand(oEnter,SpeakString(sMessage));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
