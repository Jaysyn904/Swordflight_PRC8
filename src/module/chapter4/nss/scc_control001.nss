int StartingConditional()
{
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 int nDigitA=GetLocalInt(OBJECT_SELF,"DIGITA");
 int nDigitB=GetLocalInt(OBJECT_SELF,"DIGITB");
 int nDigitC=GetLocalInt(OBJECT_SELF,"DIGITC");

 if (sID=="001")
  {
   if (nDigitA != 1)
    return FALSE;

   if (nDigitB != 1)
    return FALSE;

   if (nDigitC != 3)
    return FALSE;
  }

 else if (sID=="002")
  {
   if (nDigitA != 4)
    return FALSE;

   if (nDigitB != 8)
    return FALSE;

   if (nDigitC != 8)
    return FALSE;
  }

 return TRUE;
}
