void main()
{
 object oPC=GetFirstPC();
 object oPort=GetObjectByTag("shipportal002");
 int nCount=GetLocalInt(oPort,"TIMECOUNT");
 int nActive=GetLocalInt(OBJECT_SELF,"ACTIVE");
 int nUW=GetLocalInt(oPC,"UNDERWATER");
 int nHit=GetMaxHitPoints(oPC)/4;


 if (nActive==FALSE)
  return;

 if (nCount < 1)
  {
   SetLocalInt(oPort,"TIMECOUNT",1);
   FloatingTextStringOnCreature("Four hours until protections fade.",oPC);
   DelayCommand(180.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==1)
  {
   SetLocalInt(oPort,"TIMECOUNT",2);
   FloatingTextStringOnCreature("Three hours and 30 minutes until protections fade.",oPC);
   DelayCommand(180.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==2)
  {
   SetLocalInt(oPort,"TIMECOUNT",3);
   FloatingTextStringOnCreature("Three hours until protections fade.",oPC);
   DelayCommand(180.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==3)
  {
   SetLocalInt(oPort,"TIMECOUNT",4);
   FloatingTextStringOnCreature("Two hours and 30 minutes until protections fade.",oPC);
   DelayCommand(180.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==4)
  {
   SetLocalInt(oPort,"TIMECOUNT",5);
   FloatingTextStringOnCreature("Two hours until protections fade.",oPC);
   DelayCommand(180.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==5)
  {
   SetLocalInt(oPort,"TIMECOUNT",6);
   FloatingTextStringOnCreature("One hours and 30 minutes until protections fade.",oPC);
   DelayCommand(180.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==6)
  {
   SetLocalInt(oPort,"TIMECOUNT",7);
   FloatingTextStringOnCreature("One hour until protections fade.",oPC);
   DelayCommand(90.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==7)
  {
   SetLocalInt(oPort,"TIMECOUNT",8);
   FloatingTextStringOnCreature("45 minutes until protections fade.",oPC);
   DelayCommand(90.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==8)
  {
   SetLocalInt(oPort,"TIMECOUNT",9);
   FloatingTextStringOnCreature("30 minutes until protections fade.",oPC);
   DelayCommand(90.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==9)
  {
   SetLocalInt(oPort,"TIMECOUNT",10);
   FloatingTextStringOnCreature("15 minutes until protections fade.",oPC);
   DelayCommand(30.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==10)
  {
   SetLocalInt(oPort,"TIMECOUNT",11);
   FloatingTextStringOnCreature("10 minutes until protections fade.",oPC);
   DelayCommand(30.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==11)
  {
   SetLocalInt(oPort,"TIMECOUNT",12);
   FloatingTextStringOnCreature("Only 5 minutes until protections fade!",oPC);
   DelayCommand(30.0,ExecuteScript("s_sunktimer001",oPort));
  }

 else if (nCount==12)
  {
   if (nUW==TRUE)
    {
     FloatingTextStringOnCreature("Protections have faded! You must get out quickly.",oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHit,DAMAGE_TYPE_BLUDGEONING),oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(nHit),oPC);
    }

   DelayCommand(5.0,ExecuteScript("s_sunktimer001",oPort));
  }
}
