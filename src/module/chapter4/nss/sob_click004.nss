void main()
{
 object oPC=GetClickingObject();

 DelayCommand(2.5,FloatingTextStringOnCreature("This door leads into what appears to be another layer of the Abyss.",oPC));
 ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
