void main()
{
 object oArea=GetObjectByTag("ar_uxerx007");
 int nCount=GetLocalInt(oArea,"LICHDEATH");
 object oZar=GetObjectByTag("zarala001");
 object oSchnel=GetObjectByTag("schnella001");
 object oPC=GetLastKiller();

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 int nXP=GetXP(oPC);
 int nPenalty=nCount*25;

 if (nCount < 1)
  {
   if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oZar))
    AssignCommand(oZar,SpeakString("Stopped him for now, but so long as his phylactery is intact, he can keep coming back."));

   else if (GetAssociateType(oSchnel)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oSchnel))
    AssignCommand(oSchnel,SpeakString("Beware, for so long as his phylactery remains intact, this lich has been only temporarily incapacitated."));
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
