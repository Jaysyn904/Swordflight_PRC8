void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}


void main()
{
 object oPC=GetPCSpeaker();
 object oCircle=GetNearestObjectByTag("pl_mazecircle001");
 location lCircle=GetLocation(oCircle);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lCircle);
 DelayCommand(0.5,ActionCreate("nalfeshnee001",lCircle));
 GiveXPToCreature(oPC,50);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
