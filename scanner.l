/* 
   LahoriLang Scanner
   Name: Shaigan Haider
   ID: L1F22BSCS0513
   Lexical analyzer for mini C++ style Punjabi language.
*/



%{
#include <stdio.h>
#include <stdlib.h>

FILE *tokFile, *errFile;
int line = 1;   
%}

%option noyywrap

%%


"jay"           { fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"nahi_te"       {fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"dass"          {  fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"wapis"         { fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"pura_number"   {  fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"jado_tak"      { fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"ruk_ja"        { fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"agge_chal"     { fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"nava_kam"      { fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"shuru_kar"     { fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"nava"          {  fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"mukao"         { fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext); }
"adha_number"   {fprintf(tokFile, "Line %d: KEYWORD → %s\n", line, yytext);}


"=="            { fprintf(tokFile, "Line %d: OPERATOR → %s\n", line, yytext); }
"="             { fprintf(tokFile, "Line %d: OPERATOR → %s\n", line, yytext); }
"+"             {  fprintf(tokFile, "Line %d: OPERATOR → %s\n", line, yytext); }
"-"             { fprintf(tokFile, "Line %d: OPERATOR → %s\n", line, yytext); }
"*"             { fprintf(tokFile, "Line %d: OPERATOR → %s\n", line, yytext); }
"%%"            { fprintf(tokFile, "Line %d: OPERATOR → %s\n", line, yytext); } 
"/"             {  fprintf(tokFile, "Line %d: OPERATOR → %s\n", line, yytext); }
"<"             { fprintf(tokFile, "Line %d: OPERATOR → %s\n", line, yytext); }
">"             { fprintf(tokFile, "Line %d: OPERATOR → %s\n", line, yytext); }


";"             { fprintf(tokFile, "Line %d: PUNCTUATION → %s\n", line, yytext); }
"("             {  fprintf(tokFile, "Line %d: PUNCTUATION → %s\n", line, yytext); }
")"             { fprintf(tokFile, "Line %d: PUNCTUATION → %s\n", line, yytext); }
"{"             { fprintf(tokFile, "Line %d: PUNCTUATION → %s\n", line, yytext); }
"}"             {fprintf(tokFile, "Line %d: PUNCTUATION → %s\n", line, yytext); }



[0-9]+[a-zA-Z_][a-zA-Z0-9_]* { fprintf(errFile, "Line %d: ERROR -> %s (invalid identifier)\n", line, yytext);}

[a-zA-Z_][a-zA-Z0-9_]* {    fprintf(tokFile, "Line %d: IDENTIFIER → %s\n", line, yytext); } //IDENTIFIERs

-?([0-9]+(\.[0-9]+)?([eE][+-]?[0-9]+)) {fprintf(tokFile, "Line %d: EXPONENTIAL -> %s\n", line, yytext);}        //exponential
-?[0-9]*\.[0-9]+ {fprintf(tokFile, "Line %d: FLOAT -> %s\n", line, yytext);}        //Float
-?[0-9]+ { fprintf(tokFile, "Line %d: NUMBER → %s\n", line, yytext); }         //(+,- Integera)





\"[^\"]*\" {    fprintf(tokFile, "Line %d: STRING → %s\n", line, yytext);   } //String

\'[^\']\' { fprintf(tokFile, "Line %d: CHARACTER -> %s\n", line, yytext);   } //Character

[ \t\r]+        ;        // for ignoring white spaces
\n              { line++; }  // increase the line count for each newline


. { fprintf(errFile, "Line %d: ERROR → %s (unrecognized symbol)\n", line, yytext);  }

%%

int main() {
    tokFile = fopen("tokens.txt", "w");

    errFile = fopen("error.log", "w");
    
    if (!tokFile || !errFile) {
        printf("Error opening output files.\n");
        exit(1);
    }

    yylex();


        fclose(tokFile);
    fclose(errFile);

    printf("Lexical analysis complete. Check tokens.txt and error.log.\n");



    return 0;
}
