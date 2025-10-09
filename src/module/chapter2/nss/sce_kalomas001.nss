void main()
{
 object oServant=GetObjectByTag("zekarservant101");
 object oDoor=GetObjectByTag("dr_zekar101");
 object oJump=GetObjectByTag("wp_servantjump001");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  {
   SetLocked(oDoor,FALSE);
   AssignCommand(oServant,ActionMoveToObject(oDoor));
   AssignCommand(oServant,ActionOpenDoor(oDoor));
   DelayCommand(7.0,AssignCommand(oServant,JumpToObject(oJump)));
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }

 else if (nTalk==6)
  {
   object oPC=GetPCSpeaker();
   PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"It is vital to the plot that this conversation and any associated cutscenes play out to the end. You had best restart from a previous save.");
  }
}
