void main()
{
 object oPC=GetFirstPC();

 DelayCommand(1.5,PopUpDeathGUIPanel(oPC,TRUE,FALSE,0,"You have fallen. Use the respawn button to escape to the Plane of Air."));
}
