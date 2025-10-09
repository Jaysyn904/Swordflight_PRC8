void main()
{
 object oPC=GetEnteringObject();
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nDoneA=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nDoneB=GetLocalInt(OBJECT_SELF,"ONCEDONE2");
 object oChest=GetObjectByTag("pl_celestial002");
 object oHaste;

 if (!GetIsPC(oPC))
  return;

 if (nDoneA==FALSE)
  {
   if (GetTag(GetItemInSlot(INVENTORY_SLOT_HEAD,oPC))=="hastehelm001")
    {
     oHaste=CreateItemOnObject("hastehelm002",oChest);
     SetStolenFlag(oHaste,TRUE);
     SetIdentified(oHaste,FALSE);
    }

   else if (GetTag(GetItemInSlot(INVENTORY_SLOT_ARMS,oPC))=="speedbracer002" || GetTag(GetItemInSlot(INVENTORY_SLOT_ARMS,oPC))=="speedbracer001")
    {
     oHaste=CreateItemOnObject("speedbracer003",oChest);
     SetStolenFlag(oHaste,TRUE);
     SetIdentified(oHaste,FALSE);
    }

   else if (GetTag(GetItemInSlot(INVENTORY_SLOT_BOOTS,oPC))=="X1_IT_MBOOTS001" || GetTag(GetItemInSlot(INVENTORY_SLOT_BOOTS,oPC))=="speedboot001"
    || GetTag(GetItemInSlot(INVENTORY_SLOT_BOOTS,oPC))=="windboot001")
    {
     oHaste=CreateItemOnObject("speedboot002",oChest);
     SetStolenFlag(oHaste,TRUE);
     SetIdentified(oHaste,FALSE);
    }

   else if (GetTag(GetItemInSlot(INVENTORY_SLOT_CARMOUR,oPC))=="fleetarmor001")
    {
     oHaste=CreateItemOnObject("fleetarmor002",oChest);
     SetStolenFlag(oHaste,TRUE);
     SetIdentified(oHaste,FALSE);
    }

   else if (GetTag(GetItemInSlot(INVENTORY_SLOT_CARMOUR,oPC))=="speedchain001")
    {
     oHaste=CreateItemOnObject("speedchain002",oChest);
     SetStolenFlag(oHaste,TRUE);
     SetIdentified(oHaste,FALSE);
    }

   else
    {
     switch (d3())
      {
       case 1:
       oHaste=CreateItemOnObject("hastehelm002",oChest);
       SetStolenFlag(oHaste,TRUE);
       SetIdentified(oHaste,FALSE);
       break;

       case 2:
       oHaste=CreateItemOnObject("speedbracer003",oChest);
       SetStolenFlag(oHaste,TRUE);
       SetIdentified(oHaste,FALSE);
       break;

       case 3:
       oHaste=CreateItemOnObject("speedboot002",oChest);
       SetStolenFlag(oHaste,TRUE);
       SetIdentified(oHaste,FALSE);
       break;
      }
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 if (nAlign==ALIGNMENT_EVIL && nDoneB==FALSE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);
  }
}
