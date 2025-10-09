void main()
{
 object oPC=GetFirstPC();
 int nUser=GetUserDefinedEventNumber();
 object oDryadA=GetObjectByTag("dryad101");
 object oDryadB=GetObjectByTag("dryad102");
 object oDryadC=GetObjectByTag("dryad103");
 object oDryadD=GetObjectByTag("dryad104");
 object oDryadE=GetObjectByTag("dryad105");

 if (nUser==100)
  {
   if (GetIsObjectValid(oDryadA) && !GetIsDead(oDryadA))
    {
     SetIsTemporaryFriend(oPC,oDryadA);
    }

   if (GetIsObjectValid(oDryadB) && !GetIsDead(oDryadB))
    {
     SetIsTemporaryFriend(oPC,oDryadB);
    }

   if (GetIsObjectValid(oDryadC) && !GetIsDead(oDryadC))
    {
     SetIsTemporaryFriend(oPC,oDryadC);
    }

   if (GetIsObjectValid(oDryadD) && !GetIsDead(oDryadD))
    {
     SetIsTemporaryFriend(oPC,oDryadD);
    }

   if (GetIsObjectValid(oDryadE) && !GetIsDead(oDryadE))
    {
     SetIsTemporaryFriend(oPC,oDryadE);
    }
  }
}
