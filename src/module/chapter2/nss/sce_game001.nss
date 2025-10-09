void main()
{
 object oPC=GetPCSpeaker();

 PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"It is vital to the plot that this conversation and any associated cutscenes play out to the end. You had best restart from a previous save.");
 //FloatingTextStringOnCreature("It is vital to the plot that this conversation be properly completed.", oPC);
 //FloatingTextStringOnCreature("Perhaps you should restart from a previous save.", oPC);
}
