Cerinta: Cifrul Playfair

Veți avea de implementat codarea şi decodarea pentru o variantă a cifrurilor Playfair. Există mai multe variante, vom alege una cât mai simplă. În continuare, aveti pasii encodării, decodarea fiind făcută în sens invers:

1. Primiti o cheie.

2. Aveți o matrice de 5x5, inițial goală. Veți pune, începând de pe prima poziție (prima linie, prima coloană), literele din cheie, parcurgând matricea pe linii, fără repetiții (dacă o literă din cheie a fost scrisă anterior, o săriti). Ulterior, matricea va fi completată cu literele care nu au fost deja scrise, în ordine alfabetică.
*Observaţie:* Dacă litera J apare în cheie, este înlocuită cu litera I. Ulterior, în matrice, litera J nu va fi scrisă. În continuare, dacă în mesajele care trebuie codate există litera J, va fi înlocuită cu litera I. Se va folosi alfabetul limbii engleze (care are 26 de litere, iar fără J exact 25, câte căsuţe are matricea).

3. După construirea matricei, veți împărți mesajul care trebuie codat în perechi de câte două litere, ignorând spațiile. Dacă aveți un număr impar de litere, veți completa ultima pereche cu X. Dacă aveți două litere identice în aceeași pereche, va fi inserat un X între ele.
*Exemplu:* Pentru cuvântul ACEEASI, împărţirea va fi: AC EX EA SI.
*Exemplu:* Pentru cuvântul COOPTAT, împărţirea va fi: CO OP TA TX.

4. Pentru fiecare pereche, începem acum encodarea. Dacă literele se află pe aceeași linie în matrice, atunci fiecare dintre ele va fi înlocuită cu litera din dreapta din matrice (de pe aceeași linie).
*Observaţie:* Dacă litera de înlocuit este ultima de pe linie, atunci se va face ciclic, fiind înlocuită cu prima literă de pe linia ei.

5. Dacă cele două litere se află pe aceeași coloană, se va înlocui fiecare cu litera de sub.
*Observaţie:* Similar, dacă litera de înlocuit este ultima de pe coloană, se va înlocui cu prima de pe coloana ei.

6. Dacă literele nu se află nici pe aceeași linie, nici pe aceeași coloană, atunci ele sunt colțurile unui dreptunghi. Vor fi înlocuite cu celelalte două colțuri ale dreptunghiului în felul următor: fiecare literă este înlocuită cu litera din coltul dreptunghiului de pe aceeasi linie cu ea, dar de pe coloana celeilalte din pereche.

## Input

1. Pe prima linie, veți avea unul dintre cuvintele "codare" sau "decodare", în funcție de operația care trebuie realizată.
2. Pe a doua linie, va fi cheia.
3. Pe a treia linie, mesajul de codat/decodat.
