void main()
{
 object oArea=GetObjectByTag("ar_abyssorcus008");
 int nCount=GetLocalInt(oArea,"LICHDEATH");
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");
 object oPC=GetLastKiller();

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 if (GetObjectType(oPC) == OBJECT_TYPE_TRIGGER)
     {
      if (GetIsObjectValid(GetTrapCreator(oPC)))
       {
        oPC=GetTrapCreator(oPC);
       }
     }

 int nXP=GetXP(oPC);
 int nPenalty=nCount*25;

 if (nCount < 1)
  {
   if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oZar))
    AssignCommand(oZar,SpeakString("Stopped him for now, but so long as his phylactery is intact, he can keep coming back."));

   else if (GetAssociateType(oGar)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oGar))
    AssignCommand(oGar,SpeakString("We have defeated the lich, but only temporarily unless we can gain access to his phylactery."));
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
