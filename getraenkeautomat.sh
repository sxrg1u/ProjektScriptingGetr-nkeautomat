#!/bin/bash

# Autor: Sergiu
# E-Mail: sergiu.bolohan@stud.bzbs.ch
# Datum: 06.05.2026
# Thema: Getränkeautomat in Bash

# Lager
lager_kaffee=$(( RANDOM % 6 ))
lager_tee=$(( RANDOM % 6 ))
lager_cola=$(( RANDOM % 6 ))
lager_sprite=$(( RANDOM % 6 ))
lager_fanta=$(( RANDOM % 6))
lager_mineral=$(( RANDOM % 6))

zeige_guthaben() {
    echo " Guthaben: $geld Rappen"
    echo "  ----------------------"
}

geld_einwerfen() {
    while true; do
        clear
        echo "=============================="
        echo "       ZAHLUNGSMETHODE        "
        echo "=============================="
        echo "1) Bargeld einwerfen"
        echo "2) TWINT"
        echo "3) PayPal"
        echo ""
        zeige_guthaben
        read -p "Auswahl (1, 2 oder 3): " zahlungsmethode

        case $zahlungsmethode in
        1)
            # Bargeld
            clear
            echo "=============================="
            echo "         BARGELD              "
            echo "=============================="
            while true; do
                read -p "Geld einwerfen (Rappen): " eingabe
                if [[ $eingabe =~ ^[0-9]+$ ]] && [ "$eingabe" -gt 0 ]; then
                    geld=$((geld + eingabe))
                    echo ""
                    echo "  $eingabe Rappen eingeworfen."
                    sleep 2
                    break
                else
                    echo "  Ungültiges Geld! Bitte eine positive Zahl eingeben."
                fi
            done
            break
            ;;
        2)
            # TWINT
            clear
            echo ""
            echo "-----------------------------------------"
            echo "|                                       |"
            echo "|             TWINT Zahlung             |"
            echo "|                                       |"
            echo "|    QR-Code Scannen um zu bezahlen     |"
            echo "|                                       |"
            echo "|                                       |"
            echo "|             ▄▄▄   ▄▄  ▄▄▄             |"
            echo "|             ▄▄▄  ▄ ▄  ▄▄▄             |"
            echo "|               ▄ ▄ ▄▄▄  ▄              |"
            echo "|             ▄▄▄  ▄  ▄ ▄ ▄             |"
            echo "|             ▄▄▄ ▄ ▄ ▄  ▄▄             |"
            echo "|                                       |"
            echo "|                                       |"
            echo "-----------------------------------------"
            echo ""
            while true; do
                read -p "  Betrag in Rappen: " eingabe
                if [[ $eingabe =~ ^[0-9]+$ ]] && [ "$eingabe" -gt 0 ]; then
                    echo ""
                    echo "  Verbindung wird hergestellt..."
                    sleep 1
                    echo "  Zahlung wird verarbeitet..."
                    sleep 1
                    zufall=$((RANDOM % 10))
                    if [ "$zufall" -eq 0 ]; then
                        echo "  TWINT Zahlung fehlgeschlagen! Bitte versuche es erneut."
                        sleep 2
                    else
                        geld=$((geld + eingabe))
                        echo "  TWINT Zahlung von $eingabe Rappen erfolgreich!"
                        sleep 2
                        break
                    fi
                else
                    echo "  Ungültiges Geld! Bitte eine positive Zahl eingeben."
                fi
            done
            break
            ;;
        3)
            # PayPal
            clear
            echo ""
            echo "-----------------------------------------"
            echo "|                                       |"
            echo "|             PayPal Zahlung            |"
            echo "|                                       |"
            echo "|    QR-Code Scannen um zu bezahlen     |"
            echo "|                                       |"
            echo "|                                       |"
            echo "|             ▄▄▄   ▄▄  ▄▄▄             |"
            echo "|             ▄▄▄  ▄ ▄  ▄▄▄             |"
            echo "|               ▄ ▄ ▄▄ ▄  ▄             |"
            echo "|             ▄▄▄  ▄  ▄ ▄ ▄             |"
            echo "|             ▄▄ ▄▄  ▄  ▄▄▄             |"
            echo "|                                       |"
            echo "|                                       |"
            echo "-----------------------------------------"
            echo ""
            while true; do
                read -p "  Betrag in Rappen: " eingabe
                if [[ $eingabe =~ ^[0-9]+$ ]] && [ "$eingabe" -gt 0 ]; then
                    echo ""
                    echo "  Verbindung wird hergestellt..."
                    sleep 1
                    echo "  Zahlung wird verarbeitet..."
                    sleep 1
                    zufall=$((RANDOM % 10))
                    if [ "$zufall" -eq 0 ]; then
                        echo "  PayPal Zahlung fehlgeschlagen! Bitte versuche es erneut."
                        sleep 2
                    else
                        geld=$((geld + eingabe))
                        echo "  PayPal Zahlung von $eingabe Rappen erfolgreich!"
                        sleep 2
                        break
                    fi
                else
                    echo "  Ungültiges Geld! Bitte eine positive Zahl eingeben."
                fi
            done
            break
            ;;
        esac
    done
}

geld_rueckgabe() {
    if [ "$geld" -gt 0 ]; then
        echo "  Geldrückgabe: $geld Rappen"
        sleep 2
    fi
}

geld_pruefen() {
    preis=$1
    if [ "$geld" -lt "$preis" ]; then
        clear
        echo ""
        echo "  Zu wenig Geld! Benötigt: $preis Rappen, Guthaben: $geld Rappen"
        echo ""
        echo "  1) Geld nachwerfen"
        echo "  2) Abbrechen"
        frage_wahl 2
        if [ "$wahl" = "1" ]; then
            geld_einwerfen
            geld_pruefen "$preis"
        else
            geld_rueckgabe
            clear
            echo ""
            echo "  Auf Wiedersehen!"
            sleep 2
            exit 0
        fi
    fi
}

wechselgeld() {
    preis=$1
    rest=$((geld - preis))
    geld=$rest
    if [ "$rest" -gt 0 ]; then
        echo "  Wechselgeld: $rest Rappen"
    else
        echo "  Kein Wechselgeld."
    fi
}

frage_wahl() {
    max=$1
    while true; do
        read -p "  Wahl: " wahl
        if [[ $wahl =~ ^[0-9]+$ ]] && [ "$wahl" -ge 1 ] && [ "$wahl" -le "$max" ]; then
            break
        else
            echo "  Ungültig! Bitte eine Zahl zwischen 1 und $max eingeben."
        fi
    done
}

frage_eiswuerfel() {
    local -n preisRef=$1
    clear
    echo ""
    echo "------------------------------"
    echo "  EISWÜRFEL"
    echo "------------------------------"
    echo "  1) Mit Eiswürfel  (+20 Rp.)"
    echo "  2) Ohne Eiswürfel"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 2
    if [ "$wahl" = "1" ]; then
        eis="(mit Eiswürfel)"
        preisRef=$((preisRef + 20))
        echo "  Neuer Preis: $preisRef Rappen"
        sleep 1
        geld_pruefen $preisRef
    else
        eis="(ohne Eiswürfel)"
    fi
}

nochmal_kaufen() {
    echo ""
    read -p "  Noch ein Getränk kaufen? (1=ja/2=nein): " antwort
    if [[ "$antwort" = "1" ]]; then
        if [ "$geld" -eq 0 ]; then
            geld_einwerfen
        fi
        menue
    else
        geld_rueckgabe
        clear
        echo ""
        echo "  Auf Wiedersehen!"
        sleep 2
        exit 0
    fi
}

menue() {
    clear
    echo ""
    echo "=============================="
    echo "       GETRÄNKEAUTOMAT        "
    echo "=============================="

    if [ "$lager_kaffee" -eq 0 ]; then
        echo "  1) Kaffee        - 300 Rp.  [AUSVERKAUFT]"
    else
        echo "  1) Kaffee        - 300 Rp.  [Noch $lager_kaffee übrig]"
    fi

    if [ "$lager_tee" -eq 0 ]; then
        echo "  2) Tee           - 250 Rp.  [AUSVERKAUFT]"
    else
        echo "  2) Tee           - 250 Rp.  [Noch $lager_tee übrig]"
    fi

    if [ "$lager_cola" -eq 0 ]; then
        echo "  3) Coca Cola     - 200 Rp.  [AUSVERKAUFT]"
    else
        echo "  3) Coca Cola     - 200 Rp.  [Noch $lager_cola übrig]"
    fi

    if [ "$lager_sprite" -eq 0 ]; then
        echo "  4) Sprite        - 200 Rp.  [AUSVERKAUFT]"
    else
        echo "  4) Sprite        - 200 Rp.  [Noch $lager_sprite übrig]"
    fi

    if [ "$lager_fanta" -eq 0 ]; then
        echo "  5) Fanta         - 200 Rp.  [AUSVERKAUFT]"
    else
        echo "  5) Fanta         - 200 Rp.  [Noch $lager_fanta übrig]"
    fi

    if [ "$lager_mineral" -eq 0 ]; then
        echo "  6) Mineralwasser - 150 Rp.  [AUSVERKAUFT]"
    else
        echo "  6) Mineralwasser - 150 Rp.  [Noch $lager_mineral übrig]"
    fi

    echo "  7) Beenden"
    echo "=============================="
    zeige_guthaben
    frage_wahl 7

    case "$wahl" in
        1) kaffee ;;
        2) tee ;;
        3) cola ;;
        4) sprite ;;
        5) fanta ;;
        6) mineral ;;
        7) geld_rueckgabe; clear; echo ""; echo "  Auf Wiedersehen!"; sleep 2; exit 0 ;;
    esac
}

kaffee() {
    if [ "$lager_kaffee" -eq 0 ]; then
        clear
        echo ""
        echo "  ✗ Kaffee ist leider ausverkauft!"
        sleep 2
        menue
        return
    fi

    kaffeePreis=300
    local sorte zucker milch eis
    geld_pruefen $kaffeePreis

    clear
    echo ""
    echo "------------------------------"
    echo "  KAFFEE SORTE"
    echo "------------------------------"
    echo "  1) Normaler Kaffee"
    echo "  2) Espresso"
    echo "  3) Cappuccino"
    echo "  4) Latte Macchiato"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 4
    case "$wahl" in
        1) sorte="Normaler Kaffee" ;;
        2) sorte="Espresso" ;;
        3) sorte="Cappuccino" ;;
        4) sorte="Latte Macchiato" ;;
    esac

    clear
    echo ""
    echo "------------------------------"
    echo "  ZUCKER"
    echo "------------------------------"
    echo "  1) Mit Zucker  (+20 Rappen)"
    echo "  2) Ohne Zucker"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 2
    if [ "$wahl" = "1" ]; then
        zucker="mit Zucker"
        kaffeePreis=$((kaffeePreis + 20))
        echo "  Neuer Preis: $kaffeePreis Rappen"
        sleep 1
        geld_pruefen $kaffeePreis
    else
        zucker="ohne Zucker"
    fi

    clear
    echo ""
    echo "------------------------------"
    echo "  MILCH"
    echo "------------------------------"
    echo "  1) Mit Milch   (+30 Rappen)"
    echo "  2) Ohne Milch"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 2
    if [ "$wahl" = "1" ]; then
        milch="mit Milch"
        kaffeePreis=$((kaffeePreis + 30))
        echo "  Neuer Preis: $kaffeePreis Rappen"
        sleep 1
        geld_pruefen $kaffeePreis
    else
        milch="ohne Milch"
    fi

    clear
    echo ""
    echo "------------------------------"
    echo "  TEMPERATUR"
    echo "------------------------------"
    echo "  1) Ice Kaffee  (+50 Rappen)"
    echo "  2) Warmer Kaffee"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 2
    if [ "$wahl" = "1" ]; then
        eis="Ice"
        kaffeePreis=$((kaffeePreis + 50))
        echo "  Neuer Preis: $kaffeePreis Rappen"
        sleep 1
        geld_pruefen $kaffeePreis
        clear
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Eiswürfel werden vorbereitet..."
        sleep 1; echo "  Kaffee wird gemahlen..."
        sleep 1; echo "  Kaffee wird gebrüht..."
        sleep 1; echo "  Kaffee wird abgekühlt..."
        sleep 1
        echo ""
    else
        eis=""
        clear
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Wasser wird erhitzt..."
        sleep 1; echo "  Kaffee wird gemahlen..."
        sleep 1; echo "  Kaffee wird gebrüht..."
        sleep 1; echo "  Kaffee wird serviert..."
        sleep 1
        echo ""
    fi

    lager_kaffee=$((lager_kaffee - 1))
    echo "=============================="
    echo "  $eis $sorte ($zucker, $milch) ist fertig!"
    wechselgeld $kaffeePreis
    echo "=============================="
    sleep 2
    nochmal_kaufen
}

tee() {
    if [ "$lager_tee" -eq 0 ]; then
        clear
        echo ""
        echo "  ✗ Tee ist leider ausverkauft!"
        sleep 2
        menue
        return
    fi

    teePreis=250
    local sorte zucker kaltOderWarm
    geld_pruefen $teePreis

    clear
    echo ""
    echo "------------------------------"
    echo "  TEE SORTE"
    echo "------------------------------"
    echo "  1) Schwarztee"
    echo "  2) Grüntee"
    echo "  3) Pfefferminztee"
    echo "  4) Kräutertee"
    echo "  5) Früchtetee"
    echo "  6) Jasmintee"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 6
    case "$wahl" in
        1) sorte="Schwarztee" ;;
        2) sorte="Grüntee" ;;
        3) sorte="Pfefferminztee" ;;
        4) sorte="Kräutertee" ;;
        5) sorte="Früchtetee" ;;
        6) sorte="Jasmintee" ;;
    esac

    clear
    echo ""
    echo "------------------------------"
    echo "  ZUCKER"
    echo "------------------------------"
    echo "  1) Mit Zucker  (+20 Rappen)"
    echo "  2) Ohne Zucker"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 2
    if [ "$wahl" = "1" ]; then
        zucker="mit Zucker"
        teePreis=$((teePreis + 20))
        echo "  Neuer Preis: $teePreis Rappen"
        sleep 1
        geld_pruefen $teePreis
    else
        zucker="ohne Zucker"
    fi

    clear
    echo ""
    echo "------------------------------"
    echo "  TEMPERATUR"
    echo "------------------------------"
    echo "  1) Warm"
    echo "  2) Kalt        (+30 Rappen)"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 2
    if [ "$wahl" = "1" ]; then
        kaltOderWarm="Warmer"
        clear
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Wasser wird erhitzt..."
        sleep 1; echo "  Teebeutel wird eingelegt..."
        sleep 1; echo "  Tee zieht..."
        sleep 1; echo "  Teebeutel wird entfernt..."
        sleep 1; echo "  Tee wird serviert..."
        sleep 1
        echo ""
    else
        kaltOderWarm="Kalter"
        teePreis=$((teePreis + 30))
        echo "  Neuer Preis: $teePreis Rappen"
        sleep 1
        geld_pruefen $teePreis
        clear
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Wasser wird erhitzt..."
        sleep 1; echo "  Teebeutel wird eingelegt..."
        sleep 1; echo "  Tee zieht..."
        sleep 1; echo "  Tee wird abgekühlt..."
        sleep 1
        echo ""
    fi

    lager_tee=$((lager_tee - 1))
    echo "=============================="
    echo "  $kaltOderWarm $sorte ($zucker) ist fertig!"
    wechselgeld $teePreis
    echo "=============================="
    sleep 2
    nochmal_kaufen
}

cola() {
    if [ "$lager_cola" -eq 0 ]; then
        clear
        echo ""
        echo "  ✗ Coca Cola ist leider ausverkauft!"
        sleep 2
        menue
        return
    fi

    colaPreis=200
    local sorte eis
    geld_pruefen $colaPreis

    clear
    echo ""
    echo "------------------------------"
    echo "  COLA SORTE"
    echo "------------------------------"
    echo "  1) Cola Normal"
    echo "  2) Cola Zero"
    echo "  3) Cola Light"
    echo "  4) Cola Vanilla"
    echo "  5) Cola Cherry"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 5
    case "$wahl" in
        1) sorte="Coca Cola Normal" ;;
        2) sorte="Coca Cola Zero" ;;
        3) sorte="Coca Cola Light" ;;
        4) sorte="Coca Cola Vanilla" ;;
        5) sorte="Coca Cola Cherry" ;;
    esac

    frage_eiswuerfel colaPreis

    clear
    if [ "$eis" = "(mit Eiswürfel)" ]; then
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Becher wird vorbereitet..."
        sleep 1; echo "  Eiswürfel werden hinzugefügt..."
        sleep 1; echo "  Cola wird eingeschenkt..."
        sleep 1
        echo ""
    else
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Becher wird vorbereitet..."
        sleep 1; echo "  Cola wird eingeschenkt..."
        sleep 1
        echo ""
    fi

    lager_cola=$((lager_cola - 1))
    echo "=============================="
    echo "  $sorte $eis ist fertig!"
    wechselgeld $colaPreis
    echo "=============================="
    sleep 2
    nochmal_kaufen
}

sprite() {
    if [ "$lager_sprite" -eq 0 ]; then
        clear
        echo ""
        echo "  ✗ Sprite ist leider ausverkauft!"
        sleep 2
        menue
        return
    fi

    spritePreis=200
    local sorte eis
    geld_pruefen $spritePreis

    clear
    echo ""
    echo "------------------------------"
    echo "  SPRITE SORTE"
    echo "------------------------------"
    echo "  1) Sprite Normal"
    echo "  2) Sprite Zero"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 2
    case "$wahl" in
        1) sorte="Sprite" ;;
        2) sorte="Sprite Zero" ;;
    esac

    frage_eiswuerfel spritePreis

    clear
    if [ "$eis" = "(mit Eiswürfel)" ]; then
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Becher wird vorbereitet..."
        sleep 1; echo "  Eiswürfel werden hinzugefügt..."
        sleep 1; echo "  Sprite wird eingeschenkt..."
        sleep 1
        echo ""
    else
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Becher wird vorbereitet..."
        sleep 1; echo "  Sprite wird eingeschenkt..."
        sleep 1
        echo ""
    fi

    lager_sprite=$((lager_sprite - 1))
    echo "=============================="
    echo "  $sorte $eis ist fertig!"
    wechselgeld $spritePreis
    echo "=============================="
    sleep 2
    nochmal_kaufen
}

fanta() {
    if [ "$lager_fanta" -eq 0 ]; then
        clear
        echo ""
        echo "  ✗ Fanta ist leider ausverkauft!"
        sleep 2
        menue
        return
    fi

    fantaPreis=200
    local sorte eis
    geld_pruefen $fantaPreis

    clear
    echo ""
    echo "------------------------------"
    echo "  FANTA SORTE"
    echo "------------------------------"
    echo "  1) Fanta Orange"
    echo "  2) Fanta Zitrone"
    echo "  3) Fanta Orange Zero"
    echo "  4) Fanta Zitrone Zero"
    echo "  5) Fanta Mango"
    echo "  6) Fanta Exotic"
    echo "  7) Fanta Pineapple"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 7
    case "$wahl" in
        1) sorte="Fanta Orange" ;;
        2) sorte="Fanta Zitrone" ;;
        3) sorte="Fanta Orange Zero" ;;
        4) sorte="Fanta Zitrone Zero" ;;
        5) sorte="Fanta Mango" ;;
        6) sorte="Fanta Exotic" ;;
        7) sorte="Fanta Pineapple" ;;
    esac

    frage_eiswuerfel fantaPreis

    clear
    if [ "$eis" = "(mit Eiswürfel)" ]; then
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Becher wird vorbereitet..."
        sleep 1; echo "  Eiswürfel werden hinzugefügt..."
        sleep 1; echo "  Fanta wird eingeschenkt..."
        sleep 1
        echo ""
    else
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Becher wird vorbereitet..."
        sleep 1; echo "  Fanta wird eingeschenkt..."
        sleep 1
        echo ""
    fi

    lager_fanta=$((lager_fanta - 1))
    echo "=============================="
    echo "  $sorte $eis ist fertig!"
    wechselgeld $fantaPreis
    echo "=============================="
    sleep 2
    nochmal_kaufen
}

mineral() {
    if [ "$lager_mineral" -eq 0 ]; then
        clear
        echo ""
        echo "  ✗ Mineralwasser ist leider ausverkauft!"
        sleep 2
        menue
        return
    fi

    mineralPreis=150
    local sorte eis
    geld_pruefen $mineralPreis

    clear
    echo ""
    echo "------------------------------"
    echo "  MINERALWASSER"
    echo "------------------------------"
    echo "  1) Mit Kohlensäure"
    echo "  2) Still (ohne Kohlensäure)"
    echo "------------------------------"
    zeige_guthaben
    frage_wahl 2
    case "$wahl" in
        1) sorte="Mineralwasser mit Kohlensäure" ;;
        2) sorte="Mineralwasser still" ;;
    esac

    frage_eiswuerfel mineralPreis

    clear
    if [ "$eis" = "(mit Eiswürfel)" ]; then
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Becher wird vorbereitet..."
        sleep 1; echo "  Eiswürfel werden hinzugefügt..."
        sleep 1; echo "  Wasser wird eingeschenkt..."
        sleep 1
        echo ""
    else
        echo ""
        echo "  Zubereitung..."
        sleep 1; echo "  Becher wird vorbereitet..."
        sleep 1; echo "  Wasser wird eingeschenkt..."
        sleep 1
        echo ""
    fi

    lager_mineral=$((lager_mineral - 1))
    echo "=============================="
    echo "  $sorte $eis ist fertig!"
    wechselgeld $mineralPreis
    echo "=============================="
    sleep 2
    nochmal_kaufen
}

geld=0
geld_einwerfen
menue