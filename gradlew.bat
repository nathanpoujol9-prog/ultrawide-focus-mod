# UltrawideFocus Mod — Minecraft 1.21.1 (Fabric)

Mod client Fabric pour jouer à Minecraft dans une fenêtre centrée sur ton écran ultrawide (3440×1440),
en laissant les bords libres pour Spotify, YouTube, etc.

---

## 🖥️ Ce que ça fait

- **F6** : bascule entre le plein écran et une fenêtre centrée de **2560×1440**
- La fenêtre est automatiquement centrée sur ton écran
- Les ~440px de chaque côté restent libres pour tes autres apps
- Un message s'affiche en jeu pour confirmer l'état

```
|  Spotify  |        Minecraft 2560×1440        |  YouTube  |
|  (~440px) |           (centré)                |  (~440px) |
```

---

## 📦 Installation

### Prérequis
- [Java 21+](https://adoptium.net/)
- [Fabric Loader 0.16+](https://fabricmc.net/use/)
- [Fabric API 0.102+ pour 1.21.1](https://modrinth.com/mod/fabric-api)

### Étapes
1. Installe Fabric pour Minecraft 1.21.1
2. Place le fichier `.jar` compilé dans le dossier `mods/` de ton profil Minecraft
3. Lance le jeu → La touche **F6** est disponible dans les paramètres de contrôles

---

## 🔨 Compiler le mod toi-même

### Pré-requis
- JDK 21
- Git

### Commandes
```bash
git clone <ce-repo>
cd ultrawide-focus-mod

# Télécharger Gradle Wrapper
gradle wrapper --gradle-version 8.8

# Compiler
./gradlew build
```

Le `.jar` sera dans `build/libs/ultrawide-focus-1.0.0.jar`.

---

## ⚙️ Personnaliser la résolution cible

Dans `src/main/java/com/ultrawidefocus/UltrawideFocusMod.java`, modifie ces deux lignes :

```java
private static final int TARGET_WIDTH  = 2560;  // ← ta largeur souhaitée
private static final int TARGET_HEIGHT = 1440;  // ← ta hauteur souhaitée
```

Quelques valeurs utiles selon ce que tu veux simuler :
| Résolution   | Équivalent écran    |
|--------------|---------------------|
| 2560 × 1440  | 27" / 32" QHD       |
| 1920 × 1080  | 24" / 27" FHD       |
| 1920 × 1200  | 16:10 classique     |
| 2560 × 1600  | 16:10 QHD           |

---

## 🎮 Changer la touche

Dans les **Options → Contrôles → UltrawideFocus**, tu peux rebinder la touche comme n'importe quelle autre.

---

## 📝 Notes techniques

- Le mod utilise directement l'API GLFW via `glfwSetWindowMonitor()` pour repositionner la fenêtre sans passer par les options Minecraft, ce qui évite les effets de bord.
- Compatible avec les autres mods Fabric (Sodium, Iris, etc.).
- Le mod est **client-only** : pas besoin de l'installer sur un serveur.

---

## 📄 Licence
MIT — fais-en ce que tu veux.
