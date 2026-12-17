// Password Strength Checker Project
/* This program reads a password, finds which character types it contains,
   gives it a score from 0 to 6 and reates it as Weak, Moderate or Strong. */


#include <stdio.h>
#include <string.h>


#define MAX_LEN 128  // size of the input buffer
#define MIN_LEN 8  // minimum length of a decent password
#define GOOD_LEN  // length that earns a bonus point


#define HAS_UPPER 1
#define HAS_LOWER 2
#define HAS_DIGIT 4
#define HAS_SPECIAL 8


// returns 1 (upper), 2 (lower), 4 (digit) or 8 (special)
int char_class(char c) {
    if(c >= 'A' && c <= 'Z')
        return HAS_UPPER;
    else if (c >= 'a' && c <= 'z')
        return HAS_LOWER;
    else if (c >= '0' && c <= '9')
        return HAS_DIGIT;
    else 
        return HAS_SPECIAL;
}


// loops over the password and ORs every char_class into a mask (0 to 15)
int get_type_mask(const char *pw, int length) {
    int mask = 0;
    for (int i = 0; i < length; i++)
        mask = mask | char_class(pw[i]);
    return mask;
}