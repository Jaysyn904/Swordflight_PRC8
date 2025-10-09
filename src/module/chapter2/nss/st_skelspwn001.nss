void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oBonesA=GetObjectByTag("skelbones101");
 object oBonesB=GetObjectByTag("skelbones102");
 object oBonesC=GetObjectByTag("skelbones103");

 if (nUser==150)
  {
   SignalEvent(oBonesA,EventUserDefined(100));
   SignalEvent(oBonesB,EventUserDefined(100));
   SignalEvent(oBonesC,EventUserDefined(100));
  }
}
