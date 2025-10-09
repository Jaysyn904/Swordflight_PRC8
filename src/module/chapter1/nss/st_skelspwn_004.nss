//Signals nearby piles of bones to turn into skeletons when PC enters trigger.

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oSkelA=GetNearestObjectByTag("skelbones001",OBJECT_SELF,1);
 object oSkelB=GetNearestObjectByTag("skelbones001",OBJECT_SELF,2);
 object oSkelC=GetNearestObjectByTag("skelbones001",OBJECT_SELF,3);
 object oSkelD=GetNearestObjectByTag("skelbones001",OBJECT_SELF,4);
 object oSkelE=GetNearestObjectByTag("skelbones001",OBJECT_SELF,5);
 object oSkelF=GetNearestObjectByTag("skelbones001",OBJECT_SELF,6);

 if (nUser==150)
  {
   if (GetIsObjectValid(oSkelA))
    {
     SignalEvent(oSkelA,EventUserDefined(100));
    }

   if (GetIsObjectValid(oSkelB))
    {
     SignalEvent(oSkelB,EventUserDefined(100));
    }

   if (GetIsObjectValid(oSkelC))
    {
     SignalEvent(oSkelC,EventUserDefined(100));
    }

   if (GetIsObjectValid(oSkelD))
    {
     SignalEvent(oSkelD,EventUserDefined(100));
    }

   if (GetIsObjectValid(oSkelE))
    {
     SignalEvent(oSkelE,EventUserDefined(100));
    }

   if (GetIsObjectValid(oSkelF))
    {
     SignalEvent(oSkelF,EventUserDefined(100));
    }

  }
}
