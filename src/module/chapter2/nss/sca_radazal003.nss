void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oSpwn=GetObjectByTag("wp_tyrtspwn001");
 location lSpwn=GetLocation(oSpwn);
 effect eSpwn=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 effect eVis=EffectVisualEffect(VFX_DUR_INVISIBILITY);

 ActionPauseConversation();
 ActionWait(1.0);
 ActionCastFakeSpellAtObject(SPELL_INVISIBILITY,OBJECT_SELF);
 DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,OBJECT_SELF,1000.0));
 ActionCastFakeSpellAtLocation(SPELL_SUMMON_CREATURE_VII,lSpwn);
 DelayCommand(7.5,ActionCreate("xairmpht001",lSpwn));
 DelayCommand(7.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpwn,lSpwn));
 DelayCommand(10.5,ActionResumeConversation());
}
