<p align="center"><a href="../../README.md">English</a> · <a href="README.zh-Hans.md">简体中文</a> · <a href="README.zh-Hant.md">繁體中文</a> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.de.md">Deutsch</a> · <b>Français</b> · <a href="README.es.md">Español</a> · <a href="README.pt-BR.md">Português (Brasil)</a> · <a href="README.it.md">Italiano</a> · <a href="README.nl.md">Nederlands</a> · <a href="README.pl.md">Polski</a> · <a href="README.ru.md">Русский</a> · <a href="README.tr.md">Türkçe</a></p>

<p align="center"><img src="../images/icon.png" alt="" width="128"></p>

<h1 align="center">DeskRise</h1>

<p align="center">
  Votre bureau assis-debout, relevé pour vous.<br>
  <a href="https://github.com/jipjacob/deskrise/releases/latest"><b>Télécharger DeskRise</b></a> · macOS 14 ou ultérieur
</p>

<p align="center"><img src="../images/menu.png" alt="Le menu de DeskRise" width="420"></p>

DeskRise est une petite app de barre des menus pour Mac qui fonctionne avec votre bureau assis-debout via Bluetooth.

- Fait monter votre bureau après une heure en position assise (vous choisissez la durée)
- Vous prévient d’abord, et vous pouvez reporter
- Se met en pause quand vous êtes loin de votre Mac
- **Descendre maintenant** et **Monter maintenant** depuis la barre des menus
- Vous indique quand une nouvelle version est disponible
- Gratuit et open source, sans compte ni suivi
- En 14 langues : anglais, chinois (simplifié et traditionnel), japonais, coréen, allemand, français, espagnol, portugais (Brésil), italien, néerlandais, polonais, russe et turc

## Bureaux compatibles

| Bureau | Statut |
|---|---|
| IKEA IDÅSEN (Linak) | Testé |
| Autres bureaux Linak avec Bluetooth (l’app *Desk Control*) | Devrait fonctionner, mais la hauteur affichée peut être inexacte |
| Bureaux TiMOTION avec le dongle Bluetooth TWD1 (l’app *Smart Move+*) | Testé |

Il vous faut un Mac avec Bluetooth et macOS 14 Sonoma ou ultérieur.

Votre bureau ne figure pas dans la liste ? Beaucoup de bureaux utilisent les mêmes quelques contrôleurs Bluetooth, il est donc peut-être compatible. Consultez [Aidez-nous à ajouter votre bureau](#aidez-nous-à-ajouter-votre-bureau).

## Installation

1. Téléchargez `DeskRise-x.y.z.zip` depuis la [dernière version](https://github.com/jipjacob/deskrise/releases/latest).
2. Décompressez-le et faites glisser **DeskRise** dans votre dossier **Applications**.
3. Ouvrez DeskRise. macOS indique qu’il ne peut pas vérifier que l’app est exempte de logiciels malveillants. Cliquez sur **Terminé**.
4. Ouvrez **Réglages Système → Confidentialité et sécurité**, faites défiler vers le bas et cliquez sur **Ouvrir quand même** à côté du message concernant DeskRise. Confirmez avec votre mot de passe ou Touch ID.
   *Sous macOS 14 Sonoma : faites un clic droit sur DeskRise dans Applications, choisissez **Ouvrir**, puis **Ouvrir** à nouveau.*
5. Autorisez DeskRise à utiliser **Bluetooth** et à envoyer des **notifications**.
6. Repérez l’icône de DeskRise dans la barre des menus, en haut à droite de votre écran. DeskRise n’a pas d’icône dans le Dock ni de fenêtre principale ; tout se trouve dans ce menu.

Les étapes 3 et 4 ne sont nécessaires qu’une seule fois. macOS demande cette confirmation parce que DeskRise est gratuit et n’est pas signé avec un certificat développeur Apple payant. Apple l’explique dans [Ouvrir une app d’un développeur non identifié sur Mac](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac). Tout le code est ici si vous souhaitez vérifier ce qu’il fait.

### Mise à jour

Quand une nouvelle version est disponible, DeskRise vous le signale une fois et l’affiche en haut de son menu. Choisissez-la pour ouvrir la page de téléchargement. Téléchargez la nouvelle version et faites-la glisser dans Applications pour remplacer l’ancienne. Vos réglages sont conservés. macOS redemande l’autorisation d’utiliser Bluetooth ; autorisez-la.

## Connecter votre bureau

À la première ouverture de DeskRise, sa fenêtre de réglages s’ouvre et commence à chercher les bureaux à proximité.

1. Fermez l’app du bureau sur votre téléphone (*Desk Control* ou *Smart Move+*). Un bureau n’accepte qu’une seule connexion à la fois.
2. **IDÅSEN :** maintenez enfoncé le bouton Bluetooth du boîtier de commande jusqu’à ce que son voyant clignote en bleu. Vous n’avez à le faire qu’une seule fois.
3. Choisissez votre bureau dans la liste (par exemple « Desk 1234 ») et cliquez sur **Utiliser ce bureau**.
4. Définissez votre **hauteur debout** : placez le bureau à la hauteur où vous aimez travailler debout et cliquez sur **Utiliser la hauteur actuelle** à côté. Faites de même pour votre **hauteur assise**, où **Descendre maintenant** amène le bureau.
5. Activez **Démarrer à l’ouverture de session** pour que DeskRise soit lancé à chaque ouverture de session.

<p align="center"><img src="../images/settings.png" alt="Les réglages de DeskRise" width="480"></p>

## Fonctionnement

- Le minuteur tourne tant que le bureau est plus proche de votre hauteur assise que de votre hauteur debout. Au bout de 60 minutes, vous recevez une notification, et 30 secondes plus tard le bureau monte à votre hauteur debout. Vous pouvez modifier ces deux durées dans les réglages.
- La barre des menus indique le temps restant avant la montée du bureau. Depuis le menu, vous pouvez **Reporter 10 min**, **Redémarrer le minuteur**, faire monter le bureau tout de suite avec **Monter maintenant**, le descendre à votre hauteur assise avec **Descendre maintenant**, ou désactiver **Montée automatique**.
- Quand vous redescendez le bureau, le minuteur repart de zéro.
- Pendant votre absence, le minuteur est suspendu et reprend à votre retour. Vous êtes considéré comme absent quand l’écran est verrouillé, que le Mac est en veille, que vous n’avez touché ni le clavier ni la souris depuis 10 minutes, ou que le bureau est hors de portée depuis 10 minutes.
- Le minuteur repart de zéro chaque nouveau jour.
- Le boîtier de commande a toujours la priorité. Si vous appuyez sur un bouton du bureau pendant que DeskRise le déplace, ou si l’anticollision du bureau l’arrête, DeskRise cesse aussitôt de pousser.

DeskRise n’a ni compte, ni outil d’analyse, ni suivi. La seule chose qu’il fait en ligne est de demander une fois par jour à GitHub si une nouvelle version est disponible ; rien à votre sujet n’est envoyé. Vous pouvez désactiver cette vérification dans les réglages avec **Rechercher les mises à jour automatiquement**.

## FAQ

**macOS redemande l’autorisation d’utiliser Bluetooth après une mise à jour.**
C’est normal. Sans certificat développeur payant, macOS considère chaque nouvelle version comme une app différente. Autorisez-la à nouveau.

**Mon bureau n’est plus alimenté la nuit (prise programmable). Dois-je le jumeler à nouveau ?**
Non. Le bureau conserve ses jumelages quand il perd le courant. DeskRise attend et se reconnecte tout seul dès que le bureau est de nouveau alimenté. Si la connexion ne se fait toujours pas, appuyez une fois sur le bouton Bluetooth du bureau.

**Le bureau peut-il bouger quand personne n’est là ?**
Non. DeskRise ne fait monter le bureau que lorsque vous êtes devant votre Mac, et vous prévient toujours d’abord. Quand l’écran est verrouillé, que le Mac est en veille ou que vous ne l’avez pas utilisé depuis 10 minutes, le minuteur attend.

**La barre des menus affiche une icône de prise.**
DeskRise n’est pas connecté au bureau. Le bureau est-il sous tension et à portée, et l’app du téléphone est-elle fermée ? La fenêtre de réglages donne plus de détails.

**Comment désinstaller DeskRise ?**
Quittez-le depuis son menu, retirez-le de **Réglages Système → Général → Ouverture** si vous l’y avez ajouté, et supprimez-le du dossier Applications. Pour supprimer aussi ses réglages, exécutez `defaults delete io.github.jipjacob.deskrise` dans Terminal.

## Aidez-nous à ajouter votre bureau

DeskRise est conçu pour que d’autres marques de bureaux puissent être ajoutées. La plupart des bureaux assis-debout avec une app utilisent un contrôleur Bluetooth de l’un des quelques fabricants (Linak, TiMOTION, Jiecang et d’autres), et chacun nécessite un petit *pilote* qui connaît ses commandes.

**Vous n’avez pas besoin de savoir coder pour aider.** [Ouvrez un ticket](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) et indiquez-nous :

1. La marque et le modèle du bureau, ainsi que la marque du contrôleur (souvent sur une étiquette du boîtier sous le plateau).
2. L’app pour téléphone que vous utilisez pour le commander.
3. Le nom du bureau en Bluetooth, tel que l’affichent la liste des bureaux de DeskRise ou les réglages Bluetooth de votre téléphone.
4. Si possible : une capture d’écran des services du bureau dans l’app gratuite *nRF Connect* (iPhone ou Android), et ce que font leurs valeurs pendant que le bureau bouge.

**Si vous programmez,** consultez ci-dessous [Ajouter une autre marque de bureau](#ajouter-une-autre-marque-de-bureau). Vous aurez besoin du bureau lui-même pour le tester. Les pull requests sont les bienvenues.

## Le compiler vous-même

Il vous faut Xcode 16 ou ultérieur.

```sh
git clone https://github.com/jipjacob/deskrise.git
cd deskrise
open DeskRise.xcodeproj
```

La logique (minuteur, protocoles des bureaux, déplacement du bureau, réglages) se trouve dans le package Swift `DeskRiseKit` et dispose de tests :

```sh
swift test --package-path DeskRiseKit
```

`scripts/release.sh 1.0.0` produit un `dist/DeskRise-1.0.0.zip` universel, signé ad hoc. Le projet Xcode est généré à partir de `project.yml` avec [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`) ; exécutez `xcodegen generate` après avoir ajouté des fichiers à l’app.

### Ajouter une autre marque de bureau

Chaque marque est un `DeskDriver` dans `DeskRiseKit/Sources/DeskRiseKit/DeskDriver.swift`. Il indique quelles caractéristiques Bluetooth utiliser, comment lire la hauteur et quelle commande amène le bureau à une hauteur donnée. Pour en ajouter un :

1. Ajoutez un cas à `DeskKind` avec sa plage de hauteurs et le service Bluetooth qu’il annonce.
2. Écrivez le protocole (analyse et commandes) avec des tests, comme `Linak.swift` et `Timotion.swift`.
3. Ajoutez un pilote et renvoyez-le depuis `DeskKind.driver`.
4. Ajoutez les services de la marque à la liste de découverte dans `DeskRise/BluetoothDeskLink.swift` et `DeskScanner.swift`, qui connaissent actuellement Linak et TiMOTION.

La boucle de déplacement et le minuteur fonctionnent avec n’importe quel pilote. Avant de commencer, [ouvrez un ticket](https://github.com/jipjacob/deskrise/issues/new?template=new-desk.md) pour que les autres sachent que vous vous en occupez. Les pull requests sont les bienvenues.

## Remerciements

Les protocoles des bureaux ont été décryptés par d’autres. Merci :

- [idasen](https://github.com/newAM/idasen) et [linak-controller](https://github.com/rhyst/linak-controller) pour le protocole Linak
- [esphome-timotion-desk-controller](https://github.com/duchu-net/esphome-timotion-desk-controller) pour le protocole TiMOTION TWD1

IKEA, IDÅSEN, Linak et TiMOTION sont des marques de leurs propriétaires respectifs. DeskRise n’est affilié à aucun d’entre eux.

## Licence

[MIT](../../LICENSE)
