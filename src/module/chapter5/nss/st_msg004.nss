void main()
{
 object oPC=GetEnteringObject();
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 if (GetIsPC(oPC) && GetLocalInt(OBJECT_SELF,"MSGREADY")==TRUE)
  {
   AssignCommand(oPC,SpeakString(sMessage));
  }
}
