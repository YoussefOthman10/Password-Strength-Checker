// Password Strength Checker Project
/* This program reads a password, finds which character types it contains,
   gives it a score from 0 to 6 and reates it as Weak, Moderate or Strong. */


#include <stdio.h>
#include <string.h>


#define MAX_LEN 128  // size of the input buffer
#define MIN_LEN 8  // minimum length of a decent password
#define GOOD_LEN 12  // length that earns a bonus point


#define HAS_UPPER 1
#define HAS_LOWER 2
#define HAS_DIGIT 4
#define HAS_SPECIAL 8


// a funtion that returns 1 (upper), 2 (lower), 4 (digit) or 8 (special)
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


// a function that turns the length and the mask into a score from 0 to 6
int calculate_score(int length, int mask) {
    int score = 0;
    if (length >= MIN_LEN)
        score++;
    if (length >= GOOD_LEN)
        score++;
    if (mask & HAS_UPPER)
        score++;
    if (mask & HAS_LOWER)
        score++;
    if (mask & HAS_DIGIT)
        score++;
    if (mask & HAS_SPECIAL)
        score++;
    return score;
}


// a function that turns the score into a word, a short password is always weak
const char* get_rating(int length, int score) {
    if(length < MIN_LEN || score <= 3)
        return "Weak";
    else if (score <= 5)
        return "Moderate";
    else 
        return "Strong";
}