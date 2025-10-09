void main()
{
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(oSelf);
 effect eVis=EffectVisualEffect(VFX_FNF_SMOKE_PUFF);
 string sID=GetStringRight(GetTag(oSelf),3);
 object oCoffin=GetObjectByTag("vmprcoffin"+sID);
 int nCount=GetLocalInt(oCoffin,"DEATHCOUNT");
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

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eVis, GetLocation(oSelf));
 SignalEvent(oCoffin,EventUserDefined(100));
 SetLocalInt(oCoffin,"DEATHCOUNT",nCount+1);
 SetLocalLocation(oArea,"GAS_LOC",GetLocation(oSelf));
 SetLocalLocation(oArea,"GAS_TARGET",GetLocation(oCoffin));
 SignalEvent(GetArea(OBJECT_SELF),EventUserDefined(100)); // create a gaseous form

 if (GetIsPC(oPC) && nCount > 0)
  {
   SendMessageToPC(oPC,"XP Penalty for requiring multiple kills:");
   SetXP(oPC,nXP-nPenalty);
  }

 ExecuteScript("sk_dth001", OBJECT_SELF);
}
