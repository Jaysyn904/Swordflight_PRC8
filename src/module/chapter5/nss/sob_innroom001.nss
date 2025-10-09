void main()
{
 object oPC=GetLastUnlocked();

 FloatingTextStringOnCreature("Note: This door will automatically close and relock in 24 hours, and you will be automatically placed outside the room if you are still in it at that time.",oPC);
 DelayCommand(8640.0,ExecuteScript("s_innroom001",OBJECT_SELF));
}
