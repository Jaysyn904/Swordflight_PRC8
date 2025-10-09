#include "prc_inc_racial"	

void main()
{
 object oUser=GetLastUsedBy();
 int nDone=GetLocalInt(OBJECT_SELF,"SIGNAL");
 int nAlertA;
 int nAlertB=1;
 object oGuard=GetNearestObjectByTag("asabi005",OBJECT_SELF,1);

 if (GetIsPC(oUser))
  {
   SpeakString("This gong is used by the Asabi to alert guards to intruders. It would be silly for you to alert them yourself, so you leave it alone.");
  }

 else if (MyPRCGetRacialType(oUser)==RACIAL_TYPE_HUMANOID_REPTILIAN && nDone==FALSE)
  {
   PlaySound("as_cv_gongring2");

   for (nAlertA=1; nAlertA<=8; nAlertA++)
    {
     SignalEvent(oGuard,EventUserDefined(100));
     nAlertB++;
     oGuard=GetNearestObjectByTag("asabi005",OBJECT_SELF,nAlertB);
    }

   SpeakString("The Sentry has sounded the gong, alerting guards to your presence. Probably they will soon be showing up in this chamber.");
   SetLocalInt(OBJECT_SELF,"SIGNAL",TRUE);
  }
}
