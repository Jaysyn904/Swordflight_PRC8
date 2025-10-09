void main()
{
 string sDigitA=IntToString(GetLocalInt(OBJECT_SELF,"DIGITA"));
 string sDigitB=IntToString(GetLocalInt(OBJECT_SELF,"DIGITB"));
 string sDigitC=IntToString(3);
 string sToken=sDigitA+sDigitB+sDigitC;

 SetLocalInt(OBJECT_SELF,"DIGITC",3);
 SetCustomToken(201,sToken);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
