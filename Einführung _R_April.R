########## R-Schulung April/Mai 2026 - Einführung ##########

### Arbeiten mit R 

## Erste Schritte

# R als Taschenrechner
1+2

# Variablen zuweisen
a<-1
b<-2

# Rechnen mit Variablen
a+b
c<-a+b
c


### Arbbeiten mit RStudio

## Arbeiten mit Vektoren u. Matrizen

# Vektoren mit der c-Funktion (concatenate) erschaffen
vektor<-c(1,2,3)
vektor1<-c(4,5,6)
vektor+vektor1
vektor2<-vektor+vektor1
vektor3<-c("a","b","c")

# bestimmte Werte eines Vektors adressieren
vektor3[2]
vektor3[1:2]
vektor3[-3]

# Vektoren als bestimmte Arten von "Variablen" definieren
vektor3<-as.factor(vektor3)
vektor3<-as.character(vektor3)

vektor1<-as.character(vektor1)
vektor1<-as.numeric(vektor1)

# Matrizen definieren
Matrix<-matrix(c(1,2,3,4,5,6,7,8,9))
Matrix<-matrix(Matrix, ncol=3)
Matrix<-matrix(c(1,2,3,4,5,6,7,8,9), nrow=3)
Matrix

# bestimmte Werte einer Matrix ansprechen
Matrix[1,1]
Matrix[,2]
Matrix[1:2,-3]

# Matrizen aus Vektoren erschaffen
Matrix1<-matrix(c(vektor,vektor1,vektor2,vektor3), ncol=4)
Matrix1

# Dataframe erschaffen
Daten<-data.frame(Matrix1)

# Variable benennen
colnames(Daten)<-c("x","y","z","Gruppe")

# direkt aus Vektoren ("Variablen)
Daten<-data.frame(vektor,vektor1,vektor2,vektor3)

# Datensatz speichern
write.csv2(Daten, "Daten.CSV")

# Datensatz importieren
Daten1<-read.csv2("Daten.CSV")

# unnötige Variable löschen
Daten1<-Daten1[,-1]


### kleines Datenmanagement

# "Variablentyp" ändern
Daten$Gruppe<-as.factor(Daten$Gruppe)
Daten$x<-as.numeric(Daten$x)
Daten$y<-as.numeric(Daten$y)
Daten$z<-as.numeric(Daten$z)

# Datensatz öffnen
Kunden<-read.csv2("Kunden.csv")

## unnötige Variablen ausschließen

# einzelne Variable löschen
Kunden$X<-NULL

# mehrere Spalten löschen
Kunden<-Kunden[,1:2]

# Datensatz nach bestimmten Variablen sortieren
Kunden<-Kunden[order(Kunden$WERT),]
Kunden<-Kunden[order(Kunden$WERT, decreasing = TRUE),]

# fehlende Werte definieren
Kunden$WERT[Kunden$WERT==999]<-NA
Kunden$Rang[Kunden$Rang=="k.A."]<-NA


## mit fehlenden Werten umgehen

# NAs aus Berechnung ausschließen
# Beispiel an der Berechnung des Mittelwertes
MittelA<-mean(Kunden$WERT[Kunden$Rang=="a"])
MittelA<-mean(Kunden$WERT[Kunden$Rang=="a"], na.rm = TRUE)
MittelB<-mean(Kunden$WERT[Kunden$Rang=="b"], na.rm = TRUE)
MittelC<-mean(Kunden$WERT[Kunden$Rang=="c"], na.rm = TRUE)

# NAs löschen
Kunden1<-(Kunden[complete.cases(Kunden),])
Kunden2<-(Kunden[complete.cases(Kunden$WERT),])
Kunden3<-na.omit(Kunden)

# Datensatz aus Umgebung löschen
remove(Kunden1)


## NAs durch Mittelwert (oder sonst was) der Variable ersetzen

# Mittelwert berechnen
mean(Kunden$WERT, na.rm = TRUE)
# neue Variable erstellen
Kunden$WERT1<-(Kunden$WERT)
# NAs durch entsprechenden Wert ersetzen
Kunden$WERT1[is.na(Kunden$WERT)]<-2


## eigene Funktion erstellen

# Beispiel: eigene Mittelwertberechneung
# Das n einer Varible bestimmen
length(Kunden$WERT)
# Summe einer Variable berechnen
sum(Kunden$WERT, na.rm = TRUE)

# eigene Fuktion zur Bestimmung des Mittelwertes schreiben
Mittelwert<-function(x) sum(x)/length(x)
Mittelwert(Kunden$WERT)

Mittelwert<-function(x) sum(x,na.rm = TRUE)/length(x)
Mittelwert(Kunden$WERT)

# R-Funktion nutzen (zu Gegencheck)
mean(Kunden$WERT, na.rm = TRUE)

# Wo liegt der Fehler?
length(Kunden$WERT)
length(Kunden$WERT, na.rm=TRUE)

# Alternative zur Bestimmung des n
complete.cases(Kunden)
sum(complete.cases(Kunden))

# Neue Funktion schreiben (diesmal richtig!)
Mittelwert<-function(x) sum(x,na.rm = TRUE)/sum(complete.cases(x))
Mittelwert(Kunden$WERT)
