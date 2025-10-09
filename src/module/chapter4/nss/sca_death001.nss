void main()
{
 object oSelf=OBJECT_SELF;
 effect eKill=SupernaturalEffect(EffectDeath());

 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eKill,oSelf));
}
