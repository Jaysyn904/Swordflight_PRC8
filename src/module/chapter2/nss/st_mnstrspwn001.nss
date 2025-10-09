void main()
{
 object oPC=GetEnteringObject();
 object oBonesA=GetObjectByTag("mirbones101");
 object oBonesB=GetObjectByTag("mirbones102");
 object oBonesC=GetObjectByTag("mirbones103");
 object oBonesD=GetObjectByTag("mirbones104");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 //int nUser=GetUserDefinedEventNumber();if (nUser==150)

 if (GetIsPC(oPC) && nDone==FALSE)
 {
  SignalEvent(oBonesA,EventUserDefined(100));
  SignalEvent(oBonesB,EventUserDefined(100));
  SignalEvent(oBonesC,EventUserDefined(100));
  SignalEvent(oBonesD,EventUserDefined(100));
  SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 }
}
