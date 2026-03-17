# Cifrul Playfair (Varianta 5x5)

[cite_start]Acest proiect reprezintă o implementare a codării și decodării unui mesaj folosind o variantă a cifrului Playfair[cite: 16].

## Descrierea Algoritmului

### 1. Construirea Matricei
* [cite_start]Se folosește o matrice de 5x5[cite: 21].
* [cite_start]Matricea se populează inițial cu literele unei chei primite, parcurgând matricea pe linii, sărind peste literele care se repetă[cite: 19, 21].
* [cite_start]Ulterior, matricea este completată cu restul literelor din alfabetul limbii engleze care nu au fost deja scrise, în ordine alfabetică[cite: 22, 24].
* [cite_start]Dacă litera "J" apare în cheie sau în mesajele ce trebuie codate, aceasta va fi înlocuită automat cu litera "I"[cite: 23, 24]. [cite_start]Prin eliminarea literei "J", alfabetul rămâne cu exact 25 de litere, număr egal cu cel al căsuțelor din matrice[cite: 24].

### 2. Pregătirea Mesajului
* [cite_start]Mesajul care trebuie codat este împărțit în perechi de câte două litere, ignorând spațiile[cite: 25].
* [cite_start]Dacă există două litere identice în aceeași pereche, va fi inserat un "X" între ele [cite: 26] [cite_start](Exemplu: *ACEEASI* devine *AC EX EA SI* [cite: 27]).
* [cite_start]Dacă se obține un număr impar de litere, ultima pereche va fi completată cu litera "X" [cite: 26] [cite_start](Exemplu: *COOPTAT* devine *CO OP TA TX* [cite: 28]).

### 3. Regulile de Codare
[cite_start]*Decodarea se face aplicând pașii în sens invers[cite: 18].*

* [cite_start]**Regula Liniei:** Dacă literele se află pe aceeași linie în matrice, fiecare dintre ele va fi înlocuită cu litera din dreapta din matrice[cite: 29]. [cite_start]Dacă litera de înlocuit este ultima de pe linie, înlocuirea se va face ciclic cu prima literă de pe linia ei[cite: 30].
* [cite_start]**Regula Coloanei:** Dacă cele două litere se află pe aceeași coloană, se va înlocui fiecare cu litera de sub[cite: 31]. [cite_start]Similar, dacă litera de înlocuit este ultima de pe coloană, se va înlocui cu prima de pe coloana ei[cite: 32].
* [cite_start]**Regula Dreptunghiului:** Dacă literele nu se află nici pe aceeași linie, nici pe aceeași coloană, ele sunt colțurile unui dreptunghi[cite: 33]. [cite_start]Fiecare literă este înlocuită cu litera din colțul dreptunghiului de pe aceeași linie cu ea, dar de pe coloana celeilalte din pereche[cite: 34].

## Formatul de Input
Programul așteaptă datele structurate pe trei linii:
1. [cite_start]**Linia 1:** Operația care trebuie realizată ("codare" sau "decodare")[cite: 41].
2. [cite_start]**Linia 2:** Cheia[cite: 42].
3. [cite_start]**Linia 3:** Mesajul de codat/decodat[cite: 43].
