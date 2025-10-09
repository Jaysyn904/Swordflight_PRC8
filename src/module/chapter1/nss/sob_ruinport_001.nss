//Script controlling portals teleporting player in ruins.

#include "s_library001"

void main()
{
 object oPC=GetLastUsedBy();
 object oArea=GetArea(OBJECT_SELF);
 object oItem=GetItemPossessedBy(oPC,"portstone001");
 int nDest=GetLocalInt(oArea,"PORTAL");
 string sID=GetStringRight(GetTag(OBJECT_SELF),1);
 int nID=StringToInt(sID);
 object oDestA=GetObjectByTag("ruinjumppt001");
 object oDestB=GetObjectByTag("ruinjumppt002");
 object oDestC=GetObjectByTag("ruinjumppt003");
 object oDestD=GetObjectByTag("ruinjumppt004");
 location lDestA=GetLocation(oDestA);
 location lDestB=GetLocation(oDestB);
 location lDestC=GetLocation(oDestC);
 location lDestD=GetLocation(oDestD);

 if (GetIsObjectValid(oItem))
  {
   if (nDest==nID)
    {
     FullJump(oPC,lDestD);
     //AssignCommand(oPC,SetFacing(DIRECTION_SOUTH));
    }

   else if (nID < 3)
    {
     FullJump(oPC,lDestC);
     //AssignCommand(oPC,SetFacing(DIRECTION_WEST));
    }

   else if (nID==3 && nDest==1)
    {
     FullJump(oPC,lDestB);
     //AssignCommand(oPC,SetFacing(DIRECTION_SOUTH));
    }

   else if (nID==3 && nDest==2)
    {
     FullJump(oPC,lDestA);
     //AssignCommand(oPC,SetFacing(DIRECTION_SOUTH));
    }

   else if (nID==4 && nDest==1)
    {
     FullJump(oPC,lDestA);
     //AssignCommand(oPC,SetFacing(DIRECTION_SOUTH));
    }

   else if (nID==4 && nDest==2)
    {
     FullJump(oPC,lDestB);
     //AssignCommand(oPC,SetFacing(DIRECTION_SOUTH));
    }
  }

 else
  {
   FloatingTextStringOnCreature("You attempt to enter this portal, but nothing happens.",oPC);
   //DelayCommand(1.0,FloatingTextStringOnCreature("Clearly something must be done before it will be usable.",oPC));
  }
}
