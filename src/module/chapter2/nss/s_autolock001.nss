void main()
{
 object oDoor=GetObjectByTag("dr_serkvault002");
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC,oDoor);
 int nCount=GetLocalInt(oDoor,"TIMECOUNT");
 int nVault=GetLocalInt(GetArea(oDoor),"INVAULT");

 if (nCount < 1)
  {
   SetLocalInt(oDoor,"TIMECOUNT",1);

   if (nVault==TRUE)
    {
     FloatingTextStringOnCreature("The door will automatically close and relock in 45 seconds.",oPC);
    }

   DelayCommand(15.0,ExecuteScript("s_autolock001",oDoor));
  }

 else if (nCount==1)
  {
   SetLocalInt(oDoor,"TIMECOUNT",2);

   if (nVault==TRUE)
    {
     FloatingTextStringOnCreature("The door will automatically close and relock in 30 seconds.",oPC);
    }

   DelayCommand(15.0,ExecuteScript("s_autolock001",oDoor));
  }

  else if (nCount==2)
  {
   SetLocalInt(oDoor,"TIMECOUNT",3);

   if (nVault==TRUE)
    {
     FloatingTextStringOnCreature("The door will automatically close and relock in 15 seconds.",oPC);
    }

   DelayCommand(10.0,ExecuteScript("s_autolock001",oDoor));
  }

  else if (nCount==3)
  {
   SetLocalInt(oDoor,"TIMECOUNT",4);

   if (nVault==TRUE)
    {
     FloatingTextStringOnCreature("You have only 5 seconds to get out!",oPC);
    }

   DelayCommand(5.0,ExecuteScript("s_autolock001",oDoor));
  }

  else
   {
    AssignCommand(oDoor,ActionCloseDoor(oDoor));
    SetLocked(oDoor,TRUE);

    if (nVault==TRUE)
    {
     FloatingTextStringOnCreature("The door closes.",oPC);
    }
   }
}
