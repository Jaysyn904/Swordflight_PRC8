void main()
{
 object oPC=GetPCSpeaker();
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nDone=GetLocalInt(GetModule(),"DARKRETURNXPB");
 object oJump;

 if (nDir==1)
  {
   oJump=GetObjectByTag("wp_rndrtrnS002");
  }

 else if (nDir==2)
  {
   oJump=GetObjectByTag("wp_rndrtrnW002");
  }

 else if (nDir==3)
  {
   oJump=GetObjectByTag("wp_rndrtrnN002");
  }

 else
  {
   oJump=GetObjectByTag("wp_rndrtrnE002");
  }

 SetLocalInt(GetModule(),"RNDCHECKA",FALSE);
 SetLocalInt(GetModule(),"BACKLOST",FALSE);
 DelayCommand(3.0,SendMessageToPC(oPC,"You return successfully."));
 AssignCommand(oPC,JumpToObject(oJump));

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,150);
   SetLocalInt(GetModule(),"DARKRETURNXPB",TRUE);
  }
}
