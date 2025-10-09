void main()
{
 object oPC=GetPCSpeaker();
 object oPieceA=GetItemPossessedBy(oPC,"rqpiece001");
 object oPieceB=GetItemPossessedBy(oPC,"rqpiece002");
 int nFix=GetLocalInt(OBJECT_SELF,"FIX")+1;

 if (!GetIsObjectValid(oPieceA) && !GetIsObjectValid(oPieceB))
  {
   SpeakString("You need to have one of the pieces.");
   ActionPauseConversation();
  }

 else if (GetIsObjectValid(oPieceA))
  {
   DestroyObject(oPieceA);

   if (nFix==1)
    SendMessageToPC(oPC,"One of the pieces needed to make this apparatus operational has been added. Another is required");

   else if (nFix==2)
    SendMessageToPC(oPC,"Both of the pieces needed to make this apparatus operational have now been added.");

   SetLocalInt(OBJECT_SELF,"FIX",nFix);
  }

 else if (GetIsObjectValid(oPieceB))
  {
   DestroyObject(oPieceB);

   if (nFix==1)
    SendMessageToPC(oPC,"One of the pieces needed to make this apparatus operational has been added. Another is required");

   else if (nFix==2)
    SendMessageToPC(oPC,"Both of the pieces needed to make this apparatus operational have now been added.");

   SetLocalInt(OBJECT_SELF,"FIX",nFix);
  }
}
