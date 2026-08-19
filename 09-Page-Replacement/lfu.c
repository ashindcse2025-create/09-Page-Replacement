#include <stdio.h>

int main()
{
    int pages[50], frames[10], frequency[10], recent[10];
    int n, f, i, j;
    int pageFaults = 0;
    int found, pos, minFreq, minRecent;

    printf("Enter number of pages: ");
    scanf("%d", &n);

    printf("Enter page reference string:\n");
    for (i = 0; i < n; i++)
    {
        scanf("%d", &pages[i]);
    }

    printf("Enter number of frames: ");
    scanf("%d", &f);

    for (i = 0; i < f; i++)
    {
        frames[i] = -1;
        frequency[i] = 0;
        recent[i] = 0;
    }

    printf("\nPage\tFrames\n");

    for (i = 0; i < n; i++)
    {
        found = 0;

        /* Check whether page is already present */
        for (j = 0; j < f; j++)
        {
            if (frames[j] == pages[i])
            {
                found = 1;
                frequency[j]++;
                recent[j] = i;
                break;
            }
        }

        /* Page fault */
        if (!found)
        {
            pageFaults++;
            pos = -1;

            /* Find empty frame */
            for (j = 0; j < f; j++)
            {
                if (frames[j] == -1)
                {
                    pos = j;
                    break;
                }
            }

            /* Find least frequently used page */
            if (pos == -1)
            {
                minFreq = frequency[0];
                minRecent = recent[0];
                pos = 0;

                for (j = 1; j < f; j++)
                {
                    if (frequency[j] < minFreq ||
                        (frequency[j] == minFreq &&
                         recent[j] < minRecent))
                    {
                        minFreq = frequency[j];
                        minRecent = recent[j];
                        pos = j;
                    }
                }
            }

            frames[pos] = pages[i];
            frequency[pos] = 1;
            recent[pos] = i;
        }

        printf("%d\t", pages[i]);

        for (j = 0; j < f; j++)
        {
            if (frames[j] == -1)
                printf("- ");
            else
                printf("%d ", frames[j]);
        }

        printf("\n");
    }

    printf("\nTotal Page Faults = %d\n", pageFaults);

    return 0;
}