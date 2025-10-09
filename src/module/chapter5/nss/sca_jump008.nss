//Jumps PC in conversation to an object whose tag is stored on object he is conversing with.

//#include "s_library001"
void main()
{
 object oPC=GetPCSpeaker();
 string sJump=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lJump=GetLocation(GetObjectByTag(sJump));
 int nDone=GetLocalInt(OBJECT_SELF,"JUMPDONE");
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);
 object oHenchA=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchB=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,2);
 object oHenchC=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,3);

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,100);
   DelayCommand(2.5,FloatingTextStringOnCreature("You have reached a location inaccesible to many.",oPC));
   SetLocalInt(OBJECT_SELF,"JUMPDONE",TRUE);
  }

 //FullJump(oPC,lJump);
 AssignCommand(oPC,JumpToLocation(lJump));

 if (GetIsObjectValid(oFamiliar))
  {
   if (GetCreatureSize(oFamiliar)==CREATURE_SIZE_SMALL || GetCreatureSize(oFamiliar)==CREATURE_SIZE_TINY)
    {
     AssignCommand(oFamiliar,JumpToLocation(lJump));
    }
  }

 if (GetIsObjectValid(oAnimal))
  {
   if (GetCreatureSize(oAnimal)==CREATURE_SIZE_SMALL || GetCreatureSize(oAnimal)==CREATURE_SIZE_TINY)
    {
     AssignCommand(oAnimal,JumpToLocation(lJump));
    }
  }

 if (GetIsObjectValid(oSummoned))
  {
   if (GetCreatureSize(oSummoned)==CREATURE_SIZE_SMALL || GetCreatureSize(oSummoned)==CREATURE_SIZE_TINY)
    {
     AssignCommand(oSummoned,JumpToLocation(lJump));
    }
  }

 if (GetIsObjectValid(oDominated))
  {
   if (GetCreatureSize(oDominated)==CREATURE_SIZE_SMALL || GetCreatureSize(oDominated)==CREATURE_SIZE_TINY)
    {
     AssignCommand(oDominated,JumpToLocation(lJump));
    }
  }

  if (GetIsObjectValid(oHenchA))
   {
    if (GetCreatureSize(oHenchA)==CREATURE_SIZE_SMALL || GetCreatureSize(oHenchA)==CREATURE_SIZE_TINY)
     {
      AssignCommand(oHenchA,JumpToLocation(lJump));
     }
   }

 if (GetIsObjectValid(oHenchB))
   {
    if (GetCreatureSize(oHenchB)==CREATURE_SIZE_SMALL || GetCreatureSize(oHenchB)==CREATURE_SIZE_TINY)
     {
      AssignCommand(oHenchB,JumpToLocation(lJump));
     }
   }

 if (GetIsObjectValid(oHenchC))
   {
    if (GetCreatureSize(oHenchC)==CREATURE_SIZE_SMALL || GetCreatureSize(oHenchC)==CREATURE_SIZE_TINY)
     {
      AssignCommand(oHenchC,JumpToLocation(lJump));
     }
   }
}
