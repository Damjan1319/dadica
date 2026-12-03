# Dadica – test verzija

Mreža koja povezuje porodice i proverene dadilje. Ovo je **test**: imena, slike, ocene i cene su izmišljeni, a prijava služi samo da svaki telefon bude u svojoj ulozi. Ne unosi prave podatke.

## Test nalozi

| Nalog | Email | Lozinka | Uloga u testu |
| --- | --- | --- | --- |
| Porodica | porodica@dadica.test | porodica123 | Jelena Stojanović, mama dvoje dece |
| Dadilja | dadilja@dadica.test | dadilja123 | Teodora Marković, proverena dadilja |
| Admin | admin@dadica.test | admin123 | Ti: provere i prijave |

Na ekranu za prijavu postoji dugme „Popuni“ za svaki nalog.

## Kako se koristi

Aplikacija radi kao da je puštena, samo sa tri test naloga. Nema vodiča ni simulacija vremena.

- **Porodica**: popunjava profil, grad i decu (Moj profil), traži dadilje po gradu i tačnom vremenu (početak + trajanje od 1 sata do 3 dana), zakazuje upoznavanje, posle dogovora zakazuje čuvanje u slobodnom terminu, prati dnevnik i ocenjuje.
- **Dadilja**: popunjava svoje podatke i gradove u kojima radi, pravi raspored (Raspored: slobodni periodi od–do sa gradom, preko noći ili više dana, brzi izbori i ponavljanje; najkraće čuvanje i cena za ceo dan), prihvata upoznavanja i čuvanja, na dan čuvanja potvrđuje dolazak, vodi dnevnik i završava čuvanje. Trajanje se računa po stvarnom vremenu.
- **Admin**: odobrava provere i rešava prijave. Dugme „Obriši test podatke“ vraća sve na početak za sva tri naloga.

## Postavljanje na GitHub Pages (besplatno)

1. Fajlovi su u korenu repozitorijuma (`index.html`, `config.js` …).
2. Na GitHub-u: **Settings → Pages → Build and deployment → Source: Deploy from a branch → Branch: `main`, folder `/ (root)` → Save**.
3. Posle 1–2 minuta sajt je na `https://<korisnik>.github.io/<repozitorijum>/`.

Repozitorijum mora biti **javan** za besplatni GitHub Pages.

## Dva načina rada

**Bez baze (podrazumevano).** `config.js` je prazan, pa se podaci čuvaju samo na uređaju. Na jednom telefonu se odjaviš i prijaviš drugim nalogom, i tako prolaziš ceo scenario.

**Sa zajedničkom bazom (za test na tri telefona).** Šta uradiš na jednom telefonu, za oko 4 sekunde se vidi na drugom.

1. Napravi besplatan nalog i projekat na [supabase.com](https://supabase.com).
2. **SQL Editor → New query**: nalepi sadržaj fajla `supabase.sql` i klikni **Run**.
3. **Project Settings → API**: kopiraj **Project URL** i **anon public** ključ.
4. Upiši ih u `config.js`:

```js
window.DADICA_CONFIG = {
  supabaseUrl: 'https://xxxxxxxx.supabase.co',
  supabaseKey: 'eyJhbGciOi...'
};
```

5. Commit i push. GitHub Pages se osveži za minut ili dva.

`anon` ključ sme da bude javan, ali uz ovakva pravila **svako ko ima link može da menja test podatke**. Za pravu aplikaciju potrebni su pravi nalozi, provera na serveru i pravila po korisniku (vidi PHP verziju i dokument o bezbednosti).

## Šta ovo NIJE

- Nije prava prijava: lozinke su u kodu jer su test lozinke.
- Nije za prave podatke o deci, adrese ni telefone.
- Nema slanja SMS-a, provere lične karte ni obaveštenja; to je prikazano kao simulacija.
