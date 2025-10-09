//UserDefined Event script to make caller drunk
//Based on x2_def_userdef

#include "s_library001"

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();

  if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
   {
    Intoxicate(OBJECT_SELF);
   }
}
