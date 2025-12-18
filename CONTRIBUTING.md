# Guide de contribution

## 🌿 Workflow Git

### Branches

- `main` - Production, toujours stable
- `develop` - Développement, intégration continue
- `feature/*` - Nouvelles fonctionnalités
- `fix/*` - Corrections de bugs
- `hotfix/*` - Corrections urgentes en production

### Processus

1. Créer une branche depuis `develop`
   ```bash
   git checkout develop
   git pull origin develop
   git checkout -b feature/ma-feature
   ```

2. Développer avec des commits atomiques
   ```bash
   git commit -m "feat(booking): add availability checker"
   ```

3. Pousser et créer une Pull Request vers `develop`

4. Après review, squash & merge

## 📝 Convention de commits

Format: `type(scope): description`

### Types
- `feat` - Nouvelle fonctionnalité
- `fix` - Correction de bug
- `docs` - Documentation
- `style` - Formatage (pas de changement de code)
- `refactor` - Refactoring
- `test` - Ajout/modification de tests
- `chore` - Maintenance

### Exemples
```
feat(hotels): add search by location
fix(booking): prevent double booking
docs(readme): update installation steps
test(room): add availability specs
```

## 🧪 Tests

- Écrire des tests pour toute nouvelle fonctionnalité
- Maintenir une couverture > 80%
- Lancer les tests avant de push

```bash
bundle exec rspec
```

## 🎨 Style de code

- Suivre les conventions Ruby/Rails
- Utiliser Rubocop pour le linting

```bash
bundle exec rubocop
bundle exec rubocop -a  # Auto-fix
```

## 📋 Checklist PR

- [ ] Tests passent
- [ ] Rubocop passe
- [ ] Documentation mise à jour si nécessaire
- [ ] Pas de `binding.pry` ou `debugger` oublié
- [ ] Migrations réversibles
