void ActionCreate(string sCreature, location lLoc, effect eSpawn)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eSpawn,oCritter);
}

void main()
{
 object oPC=GetPCSpeaker();
 int nXP=80+d10();
 location lSpwnA=GetLocation(GetObjectByTag("wp_acidpool001"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_acidpool002"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_acidpool003"));
 location lSpwnD=GetLocation(GetObjectByTag("wp_acidpool004"));
 effect eSpwnA=EffectVisualEffect(VFX_FNF_SUMMON_GATE);
 effect eSpwnB=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 object oVis=GetNearestObjectByTag("sparkpurple001");

 PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
 DestroyObject(oVis,0.1);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpwnA,lSpwnA);
 DelayCommand(2.2,ActionCreate("elemooze004",lSpwnA,eSpwnB));
 DelayCommand(2.2,ActionCreate("elemooze002",lSpwnB,eSpwnB));
 DelayCommand(2.2,ActionCreate("elemooze002",lSpwnC,eSpwnB));
 DelayCommand(2.2,ActionCreate("elemooze004",lSpwnD,eSpwnB));
 DelayCommand(1.1,ActionCreate("oozempht001",lSpwnA,eSpwnB));
 DelayCommand(1.1,ActionCreate("oozempht001",lSpwnB,eSpwnB));
 DelayCommand(1.1,ActionCreate("oozempht001",lSpwnC,eSpwnB));
 DelayCommand(1.1,ActionCreate("oozempht001",lSpwnD,eSpwnB));

 FloatingTextStringOnCreature("A few ooze elementals appear when you operate the lever.",oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
