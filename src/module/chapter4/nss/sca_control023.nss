void main()
{
 string sDigitA=IntToString(GetLocalInt(OBJECT_SELF,"DIGITA"));
 string sDigitB=IntToString(GetLocalInt(OBJECT_SELF,"DIGITB"));
 string sDigitC=IntToString(2);
 string sToken=sDigitA+sDigitB+sDigitC;

 SetLocalInt(OBJECT_SELF,"DIGITC",2);
 SetCustomToken(201,sToken);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
