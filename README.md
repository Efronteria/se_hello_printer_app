Aplikacja dydaktyczna wyświetlająca imię i wiadomość w różnych formatach dla zajęć o Continuous Integration, Continuous Delivery i Continuous Deployment na podstawie projektu: [https://github.com/wojciech11/se_hello_printer_app(https://github.com/wojciech11/se_hello_printer_app)]

W projekcie wykorzystamy virtual environment, dla utworzenia hermetycznego środowisko dla aplikacji:

## Tworzymy hermetyczne środowisko dla bibliotek aplikacji:
python3 -m venv .venv
### Tutorial: Virtual environment na Ubuntu – jak utworzyć środowisko Python
Link: [https://zalnet.pl/virtual-environment-na-ubuntu/(https://zalnet.pl/virtual-environment-na-ubuntu/)]
### Tutorial: Środowisko wirtualne Python w Windows – kompletny poradnik
Link: [https://zalnet.pl/srodowisko-wirtualne-python-windows/(https://zalnet.pl/srodowisko-wirtualne-python-windows/)}
### Tutorial: 

## Aktywowanie hermetycznego środowiska
source .venv/bin/activate
pip install -r requirements.txt
pip install -r test_requirements.txt

## Sprawdź listę zainstalowanych bibliotek:
pip list
Sprawdź: tutorial venv oraz biblioteki flask.

## Uruchamianie applikacji:

### Jako zwykły program
python main.py

### Albo możemy uruchomić w taki sposob:
PYTHONPATH=. FLASK_APP=hello_world flask run
### W przegladarce lub za pomoca curl:
curl 127.0.0.1:5000/
Uruchamianie testów (see: http://doc.pytest.org/en/latest/capture.html):

PYTHONPATH=. py.test
PYTHONPATH=. py.test --verbose -s
## Przydatne komendy:

### Deaktywacja środowiska wirtualnego

 #### deaktywacja
 deactivate
Aktywacja, jeśli wracamy do projektu gdzie jest już środowisko wirtalne

## Sprawdzenie, czy widzimy katalog (.venv)
## Sprawdzenie, gdzie jest wirtualne środowisko
ls -a

# aktywacja 
source .venv/bin/activate
Miejsce na twoje notatki:

# miejsce na twoje notatki
