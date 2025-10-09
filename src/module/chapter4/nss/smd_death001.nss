//Module's OnDeath Script

void main()
{
 object oPC=GetLastPlayerDied();
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");
 int nLimit=GetLocalInt(GetModule(),"BASERSPWNLIMIT");
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 if (sArea=="ar_gobruin001")
  {
   PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"It appears you cannot escape to the Plane of Air from this dead magic zone.");
  }

 else if (nRspwn < nLimit)
  {
   DelayCommand(1.5,PopUpDeathGUIPanel(oPC,TRUE,FALSE,0,"You have fallen. Use the respawn button to escape to the Plane of Air."));
  }

 else
  {
   PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"You have died one time too many.");
  }
}
