void main()
{
 object oPC=GetLastOpenedBy();
 location lPC=GetLocation(oPC);
 effect eSpawn=EffectVisualEffect(VFX_FNF_SUMMON_UNDEAD);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oWight=GetNearestObjectByTag("wightspwnerx001");
 object oSkel=GetNearestObjectByTag("skelbonesx001");

 if (nDone==FALSE && GetIsPC(oPC))
  {
   CreateObject(OBJECT_TYPE_CREATURE,"lordghoul101",lPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpawn,lPC);
   SignalEvent(oWight,EventUserDefined(100));
   SignalEvent(oSkel,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
