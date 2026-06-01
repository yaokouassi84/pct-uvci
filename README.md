# PCT-UVCI

Application web Jakarta EE/JSP pour la gestion pedagogique PCT-UVCI.

## Prerequis

- Java 17
- Maven 3.9+
- Serveur Jakarta EE 9.1 compatible avec Servlet 5.0
- MySQL

## Configuration de la base de donnees

Par defaut, l'application utilise :

- URL : `jdbc:mysql://localhost:3306/pct?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC`
- Utilisateur : `root`
- Mot de passe : vide

Ces valeurs peuvent etre surchargees sans modifier le code :

```powershell
$env:PCT_DB_URL="jdbc:mysql://localhost:3306/pct?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC"
$env:PCT_DB_USER="root"
$env:PCT_DB_PASSWORD=""
```

Les memes cles peuvent aussi etre passees en proprietes JVM :

```powershell
-DPCT_DB_URL=jdbc:mysql://localhost:3306/pct -DPCT_DB_USER=root -DPCT_DB_PASSWORD=
```

## Commandes utiles

```powershell
mvn test
mvn package
```

Le fichier WAR produit est `target/pct-uvci.war`.
