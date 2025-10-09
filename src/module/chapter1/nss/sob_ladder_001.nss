void main()
{
 string sTag=GetTag(OBJECT_SELF);
 string sTagnum=GetStringRight(sTag,1);
 object oTrig=GetObjectByTag("trapdoortg_30"+sTagnum);
 object oPC=GetLastUsedBy();
 location lDest=GetLocation(GetObjectByTag("DST_"+sTag));

 if (GetIsPC(oPC))
  {
   SetLocalObject(oTrig,"PCUSE",oPC);
  }

 SignalEvent(oTrig,EventUserDefined(101));
 AssignCommand(oPC,JumpToLocation(lDest));
}
