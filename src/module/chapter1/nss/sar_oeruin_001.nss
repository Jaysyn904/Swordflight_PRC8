void main()
{
 object oPC=GetEnteringObject();
 //object oEnc=GetObjectByTag("ghoulenc002");
 //int nEnc=GetLocalInt(OBJECT_SELF,"SETENC");
 int nXP=GetXP(oPC);
 int nLevel=GetHitDice(oPC);
 int nReward=100/nLevel;

 if (GetIsPC(oPC) && !GetIsPossessedFamiliar(oPC)
     && GetLocalInt(GetModule(),"RUINENTER") < 1)
  {
   FloatingTextStringOnCreature("You have reached the ancient buried ruins.",oPC);

   if (nXP < 3000)
    {
     GiveXPToCreature(oPC,(3000-nXP)+nReward);
    }

   else
    {
     GiveXPToCreature(oPC,nReward);
    }

   SetLocalInt(GetModule(),"RUINENTER",1);
  }

 /*if (GetIsPC(oPC) && !GetEncounterActive(oEnc)
     && nEnc <= 3)
   {
    SetEncounterActive(TRUE,oEnc);
    SetLocalInt(OBJECT_SELF,"SETENC",nEnc+1);
   }*/
}
