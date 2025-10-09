void main()
{
 object oPC=GetPCSpeaker();

 ActionGiveItem(GetItemPossessedBy(OBJECT_SELF,"portstone001"),oPC);
 GiveXPToCreature(oPC,200); //175
 DelayCommand(2.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(TRUE),OBJECT_SELF));
}
