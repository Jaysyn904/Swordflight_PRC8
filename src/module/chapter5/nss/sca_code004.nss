void main()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"HARPERSPY");

 if (nQuest < 1)
  {
   SetLocalInt(GetModule(),"HARPERSPY",1);
   SendMessageToPC(oPC,"You have discovered evidence of a potential traitor among the Harpers.");
  }

 else
  {
   SendMessageToPC(oPC,"You have discovered further evidence of a potential traitor among the Harpers.");
  }

 GiveXPToCreature(oPC,50);
 //SetLocalInt(OBJECT_SELF,"PCTALK",1);
 ExecuteScript("sca_henchchk001",OBJECT_SELF);
}
