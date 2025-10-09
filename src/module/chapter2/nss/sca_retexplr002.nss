void main()
{
 object oPC=GetPCSpeaker();
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nDone=GetLocalInt(GetModule(),"DARKRETURNXP");
 object oJump;

 if (nDir==1)
  {
   oJump=GetObjectByTag("wp_rndrtrnS001");
  }

 else if (nDir==2)
  {
   oJump=GetObjectByTag("wp_rndrtrnW001");
  }

 else if (nDir==3)
  {
   oJump=GetObjectByTag("wp_rndrtrnN001");
  }

 else
  {
   oJump=GetObjectByTag("wp_rndrtrnE001");
  }

 SetLocalInt(GetModule(),"RNDCHECKA",FALSE);
 SetLocalInt(GetModule(),"BACKLOST",FALSE);
 DelayCommand(3.0,SendMessageToPC(oPC,"You return successfully."));
 AssignCommand(oPC,JumpToObject(oJump));

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,150);
   SetLocalInt(GetModule(),"DARKRETURNXP",TRUE);
  }
}
