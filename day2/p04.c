#include <stdio.h>
#include <string.h>

int main()
{
	char seq[1000];
	int  len, i, total=0;

	scanf("%s", seq);
	len = strlen(seq);

	for(i = 0 ; i < len ; i++)
		{
			if( seq[i] == 'D' || seq[i] == 'E' || seq[i] == 'H' || seq[i] == 'K' ||
			    seq[i] == 'N' || seq[i] == 'Q' || seq[i] == 'R' )
				{ printf(" "); }

			else if( seq[i] == 'S' || seq[i] == 'T' || seq[i] == 'G') 
				{ printf("."); }

			else if(seq[i] == 'A' || seq[i] == 'C' || seq[i] == 'M' || seq[i] == 'P' )
				{ printf(":"); }

			else
				{printf("*"); }

		}


}
