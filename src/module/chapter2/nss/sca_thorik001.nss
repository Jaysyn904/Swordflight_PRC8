void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetFirstItemInInventory(oPC);
 int nMetal=0;

 while (oItem != OBJECT_INVALID)
  {
   if (GetTag(oItem)=="adamantine001" || GetTag(oItem)=="mithral001" || GetTag(oItem)=="x2_it_cmat_adam"
       || GetTag(oItem)=="x2_it_cmat_mith" || GetTag(oItem)=="NW_IT_MSMLMISC16")
    {
     nMetal=nMetal+1;
    }

   oItem=GetNextItemInInventory(oPC);
  }

 SetCustomToken(201,IntToString(nMetal*500));
}
