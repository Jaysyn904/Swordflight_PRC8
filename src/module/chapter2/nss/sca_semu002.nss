void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 location lSpwn=GetLocation(GetObjectByTag("wp_haraxpt001"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
 DelayCommand(2.0,ActionCreate("harax001",lSpwn));
 SetLocalInt(OBJECT_SELF,"PCTALK",4);
}
