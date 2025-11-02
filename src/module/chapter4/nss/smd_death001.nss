//Module's OnDeath Script

void main()
{
 object oPC=GetLastPlayerDied();
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");
 int nLimit=GetLocalInt(GetModule(),"BASERSPWNLIMIT");

 if (nRspwn < nLimit)
  {
   DelayCommand(1.5,PopUpDeathGUIPanel(oPC,TRUE,FALSE,0,"You have fallen. Use the respawn button to escape to the Plane of Air."));
  }

 else
  {
   PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"You have died one time too many.");
  }
}
