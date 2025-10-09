void main()
{
 object oPC=GetPCSpeaker();
 int nfine=GetHitDice(oPC)*100;
 string sfine=IntToString(nfine);
 SetCustomToken(100,sfine);
 SetIsTemporaryNeutral(oPC,OBJECT_SELF);
 SetIsTemporaryNeutral(OBJECT_SELF,oPC);
}
