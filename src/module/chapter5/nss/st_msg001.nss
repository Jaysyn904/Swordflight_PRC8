void main()
{
 object oPC=GetEnteringObject();
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString(sMessage));
  }
}
