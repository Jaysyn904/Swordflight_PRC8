void main()
{
 object oArea=GetObjectByTag("ar_warquest003");
 int nCount=GetLocalInt(oArea,"KEGCOUNT");

 SetLocalInt(oArea,"KEGCOUNT",nCount+1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
