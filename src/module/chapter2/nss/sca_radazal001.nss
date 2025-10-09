void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oSpwn=GetObjectByTag("wp_tyrtspwn001");
 location lSpwn=GetLocation(oSpwn);
 effect eSpwn=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 ActionPauseConversation();
 ActionWait(1.0);
 ActionCastFakeSpellAtLocation(SPELL_SUMMON_CREATURE_VII,lSpwn);
 DelayCommand(2.5,ActionCreate("xfirempht001",lSpwn));
 DelayCommand(2.5,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpwn,lSpwn));
 DelayCommand(4.0,ActionResumeConversation());
}
