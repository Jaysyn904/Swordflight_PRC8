void main()
{
 object oPC=GetPCSpeaker();
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nRnd=Random(10)+1;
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

 if (nRnd > 7)
  {
   SetLocalInt(GetModule(),"BACKLOST",FALSE);
   DelayCommand(3.0,SendMessageToPC(oPC,"You return successfully."));
   AssignCommand(oPC,JumpToObject(oJump));
  }

 else
  {
   SetLocalInt(GetModule(),"BACKLOST",TRUE);
   DelayCommand(3.0,SendMessageToPC(oPC,"You get lost heading back, ending up here. You will have to set out again and make another attempt."));
   ExecuteScript("sca_rndexplr001",OBJECT_SELF);
  }
}
