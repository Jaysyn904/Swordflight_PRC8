void main()
{
 object oArea=GetObjectByTag("ar_glab001");
 int nCount=GetLocalInt(oArea,"LICHDEATH");
 object oZar=GetObjectByTag("zarala001");
 object oBrgo=GetObjectByTag("broadfoot001");
 object oBrna=GetObjectByTag("broadfoot002");
 object oPC=GetLastKiller();

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 int nXP=GetXP(oPC);
 int nPenalty=nCount*25;

 if (nCount < 1)
  {
   if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oZar))
    AssignCommand(oZar,SpeakString("Since we're dealing with a lich, we should see if we can locate his phylactery and destroy it, or he will soon return to life and come after us."));

   else if (GetAssociateType(oBrgo)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oBrgo))
    AssignCommand(oZar,SpeakString("Since we're dealing with a lich, we should see if we can locate his phylactery and destroy it, or he will soon return to life and come after us."));

   else if (GetAssociateType(oBrna)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oBrna))
    AssignCommand(oZar,SpeakString("Since we're dealing with a lich, we should see if we can locate his phylactery and destroy it, or he will soon return to life and come after us."));
  }

 if (GetIsPC(oPC) && nCount > 0)
  {
   SendMessageToPC(oPC,"XP Penalty for requiring multiple kills:");
   SetXP(oPC,nXP-nPenalty);
  }

 SetLocalInt(oArea,"LICHDEATH",nCount+1);
 SignalEvent(oArea,EventUserDefined(100));

 ExecuteScript("nw_c2_default7", OBJECT_SELF);
}
