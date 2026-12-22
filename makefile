.PHONY: all clean

all: README.md

README.md: guessinggame.sh makefile
	printf "# Jeu de devinette\n\nDate et heure d'exécution de make : %s\n\nNombre de lignes de code dans guessinggame.sh : %s\n" "$$(date '+%Y-%m-%d %H:%M:%S %Z')" "$$(wc -l < guessinggame.sh)" > README.md

clean:
	rm -f README.md
