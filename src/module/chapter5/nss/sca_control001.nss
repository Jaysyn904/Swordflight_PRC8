void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oPC=GetPCSpeaker();
 object oSpwn=GetObjectByTag("wp_drow001");
 location lSpwn=GetLocation(oSpwn);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMONDRAGON);

 DelayCommand(0.3,ActionCreate("spiderphase002",lSpwn));
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwn);
 //SpeakString("A monstrous spider is summoned.");
 GiveXPToCreature(oPC,25);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
