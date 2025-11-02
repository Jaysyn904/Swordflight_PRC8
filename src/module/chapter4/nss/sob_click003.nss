void main()
{
 object oPC=GetClickingObject();

 DelayCommand(2.5,FloatingTextStringOnCreature("Bizarrely, this door leads into a completely different part of this Abyssal layer, rather than the next level of the Temple. Apparently you cannot rely on three-dimensional logic to apply in extra-planar realms.",oPC));
 ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
