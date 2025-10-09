void main()
{
 object oPC=GetLastUsedBy();
 object oPlace=GetObjectByTag("wp_orcus002");
 location lPort=GetLocation(oPlace);
 object oPort=GetObjectByTag("pl_portal010");
 int nPort=GetLocalInt(OBJECT_SELF,"PORTAL");
 int nCount=GetLocalInt(OBJECT_SELF,"REWARDDONE");

 if (nPort==FALSE)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_portal010",lPort,TRUE);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"PORTAL",TRUE);
   SpeakString("Operating the lever causes a portal to open nearby.");
   SetLocalInt(OBJECT_SELF,"ONCEDONE2",FALSE);

   if (nCount < 1)
    {
     GiveXPToCreature(oPC,50);
     SetLocalInt(OBJECT_SELF,"REWARDDONE",nCount+1);
     SetMapPinEnabled(oPlace,1);
     AddJournalQuestEntry("j_abyssE",1,oPC);
    }
  }

 else
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   DestroyObject(oPort);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SetLocalInt(OBJECT_SELF,"PORTAL",FALSE);
   SpeakString("The portal closes.");

   if (nCount < 2)
    {
     GiveXPToCreature(oPC,25);
     SetLocalInt(OBJECT_SELF,"REWARDDONE",nCount+1);
    }
  }
}
