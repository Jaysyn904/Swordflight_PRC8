void main()
{
 object oPC=GetFirstPC();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oArea=GetObjectByTag("ar_sharpwood007");
 int nCount=GetLocalInt(oArea,"GOBCOUNT");
 location lSpwnA=GetLocation(GetObjectByTag("wp_moguz001"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_moguz002"));
 object oMog=GetObjectByTag("moguz003");

 if (fQuest > 1.5)
  return;

 if (nCount < 7)
  {
   SetLocalInt(oArea,"GOBCOUNT",nCount+1);
   DelayCommand(15.0,ExecuteScript("s_goblin001",oArea));

   if (nCount==2)
    FloatingTextStringOnCreature("Your attack on the goblin camp has been going on for 30 seconds.",oPC);

   else if (nCount==4)
    FloatingTextStringOnCreature("Your attack on the goblin camp has been going on for a full minute. Remember you need to get through it quickly.",oPC);

   else if (nCount==6)
    FloatingTextStringOnCreature("Your attack on the goblin camp has been going on for a minute and 30 seconds. You need to hurry!",oPC);
  }

 else
  {
   SetLocalFloat(GetModule(),"MAINQUEST",1.6);
   DestroyObject(oMog,0.0);
   FloatingTextStringOnCreature("Moguz has exited the dead magic zone! You failed to block his path in time.",oPC);
   CreateObject(OBJECT_TYPE_CREATURE,"moguz002",lSpwnA);
   CreateObject(OBJECT_TYPE_CREATURE,"goblin010",lSpwnB);
  }
}
