void main()
{
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(oSelf);
 effect eVis=EffectVisualEffect(VFX_FNF_SMOKE_PUFF);
 //string sID=GetStringRight(GetTag(oSelf),3);
 //object oCoffin=GetObjectByTag("vmprcoffin"+sID);
 int nCount=GetLocalInt(oArea,"DEATHCOUNT"); //oCoffin

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT, eVis, GetLocation(oSelf));
 //SignalEvent(oCoffin,EventUserDefined(100));
 SetLocalInt(oArea,"DEATHCOUNT",nCount+1);
 SetLocalLocation(oArea,"GAS_LOC",GetLocation(oSelf));
 SetLocalLocation(oArea,"GAS_TARGET",GetLocation(GetObjectByTag("wp_vmpr001"))); //GetLocation(oCoffin));
 SignalEvent(GetArea(OBJECT_SELF),EventUserDefined(100)); // create a gaseous form

 ExecuteScript("nw_c2_default7", OBJECT_SELF);
}
