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


// a function that prints one tip for every rule the password fails
void print_tips(int length, int mask) {
    if (length < MIN_LEN)
        printf("  Tip: use at least %d characters.\n", MIN_LEN);
    else if (length < GOOD_LEN)
        printf("  Tip: %d or more characters is even better.\n", GOOD_LEN);
    if (!(mask & HAS_UPPER))
        printf("  Tip: add an uppercase letter.\n");
    if (!(mask & HAS_LOWER))
        printf("  Tip: add a lowercase letter.\n");
    if (!(mask & HAS_DIGIT))
        printf("  Tip: add a digit.\n");
    if (!(mask & HAS_SPECIAL))
        printf("  Tip: add a special character (like ! @ # $).\n");
}


// the main function
int main(void)
{
    char pw[MAX_LEN];
    char answer[MAX_LEN];
    int length;
    int mask;
    int score;
    const char *rating;


    printf("=== Password Strength Checker ===\n");


    do {
        printf("\nEnter a password: ");
        if (fgets(pw, MAX_LEN, stdin) == NULL)
            break;

        
        length = strlen(pw);


        if (length > 0 && pw[length - 1] == '\n') {   // remove the newline character at the end of the entered password
            pw[length - 1] = '\0';
            length--;
        }


        mask   = get_type_mask(pw, length);
        score  = calculate_score(length, mask);
        rating = get_rating(length, score);


        printf("Length    : %d\n", length);
        printf("Uppercase : %s\n", (mask & HAS_UPPER)   ? "Yes" : "No");
        printf("Lowercase : %s\n", (mask & HAS_LOWER)   ? "Yes" : "No");
        printf("Digit     : %s\n", (mask & HAS_DIGIT)   ? "Yes" : "No");
        printf("Special   : %s\n", (mask & HAS_SPECIAL) ? "Yes" : "No");
        printf("Score     : %d / 6\n", score);
        printf("Rating    : %s\n", rating);
        print_tips(length, mask);


        printf("\nTest another password? (y/n): ");
        if (fgets(answer, MAX_LEN, stdin) == NULL)
            break;
    

    } while (answer[0] == 'y' || answer[0] == 'Y');

    printf("Goodbye!\n");
    return 0;
}