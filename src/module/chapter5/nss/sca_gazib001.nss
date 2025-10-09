void main()
{
 //location lOop=GetLocation(OBJECT_SELF);
 location lOop=GetLocation(GetObjectByTag("wp_oopah001"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 ActionPauseConversation();
 object oOop=CreateObject(OBJECT_TYPE_CREATURE,"oopah001",lOop,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lOop);
 DelayCommand(1.5,SignalEvent(oOop,EventUserDefined(100)));
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 DelayCommand(4.0,ActionResumeConversation());
 DelayCommand(8640.0,SetLocalInt(OBJECT_SELF,"PCTALK",1));
}
