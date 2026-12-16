class Answer {
  final String text;
  final String profile; // clé du profil auquel la réponse correspond

  const Answer(this.text, this.profile);
}

class Question {
  final String text;
  final List<Answer> answers;

  const Question(this.text, this.answers);
}

class Profile {
  final String key;
  final String emoji;
  final String title;
  final String summary;
  final String strengths;
  final String advice;

  const Profile(this.key, this.emoji, this.title, this.summary, this.strengths,
      this.advice);
}

const List<Profile> profiles = [
  Profile(
    'ocean',
    '🌊',
    "L'Océan",
    "Tu es profond(e), sensible et à l'écoute. Tu ressens beaucoup les émotions, "
        "les tiennes comme celles des autres, et tu as besoin de calme pour te ressourcer.",
    'Empathie, intuition, douceur, capacité à comprendre les autres.',
    "Accorde-toi des moments de silence et écris ce que tu ressens : "
        "c'est ainsi que ton océan reste paisible.",
  ),
  Profile(
    'flamme',
    '🔥',
    'La Flamme',
    "Tu es énergique, passionné(e) et déterminé(e). Quand tu crois en quelque chose, "
        "tu avances et tu entraînes les autres avec toi.",
    'Courage, motivation, leadership, esprit de défi.',
    "Pense à faire des pauses : une flamme brille plus longtemps quand elle "
        "peut aussi se reposer.",
  ),
  Profile(
    'arbre',
    '🌳',
    "L'Arbre",
    "Tu es stable, patient(e) et fiable. Tu construis ta vie pas à pas et "
        "les autres savent qu'ils peuvent compter sur toi.",
    'Constance, loyauté, sens de l\'organisation, calme.',
    "N'oublie pas de te demander à toi aussi ce dont tu as besoin : "
        "un arbre solide a aussi besoin d'eau et de lumière.",
  ),
  Profile(
    'vent',
    '🌬️',
    'Le Vent',
    "Tu es curieux(se), libre et créatif(ve). Tu aimes la nouveauté, "
        "les idées originales et les découvertes.",
    'Imagination, adaptabilité, ouverture d\'esprit, spontanéité.',
    "Trouve un petit rituel qui t'ancre (une routine du soir, un carnet) : "
        "il t'aidera à garder le cap sans perdre ta liberté.",
  ),
];

Profile profileByKey(String key) =>
    profiles.firstWhere((p) => p.key == key, orElse: () => profiles[0]);

const List<Question> questions = [
  Question('Un jour libre, tu préfères…', [
    Answer('Rester au calme avec un livre ou de la musique', 'ocean'),
    Answer('Lancer un projet ou un défi sportif', 'flamme'),
    Answer('Retrouver ta famille autour d\'un bon repas', 'arbre'),
    Answer('Partir explorer un endroit nouveau', 'vent'),
  ]),
  Question('Face à un problème, ton premier réflexe est…', [
    Answer('Écouter ton intuition et tes émotions', 'ocean'),
    Answer('Agir vite', 'flamme'),
    Answer('Faire un plan étape par étape', 'arbre'),
    Answer('Chercher une idée originale', 'vent'),
  ]),
  Question('Tes amis te décrivent comme quelqu\'un de…', [
    Answer('À l\'écoute et sensible', 'ocean'),
    Answer('Motivé(e) et déterminé(e)', 'flamme'),
    Answer('Fiable et patient(e)', 'arbre'),
    Answer('Drôle et imprévisible', 'vent'),
  ]),
  Question('Ton endroit préféré…', [
    Answer('Le bord de la mer', 'ocean'),
    Answer('Un endroit animé où il se passe quelque chose', 'flamme'),
    Answer('Un jardin ou une forêt', 'arbre'),
    Answer('Le sommet d\'une colline, avec une grande vue', 'vent'),
  ]),
  Question('Quand tu es fatigué(e)…', [
    Answer('Tu t\'isoles pour te ressourcer', 'ocean'),
    Answer('Tu fais du sport pour te vider la tête', 'flamme'),
    Answer('Tu retrouves ta routine habituelle', 'arbre'),
    Answer('Tu changes d\'air ou tu crées quelque chose', 'vent'),
  ]),
  Question('Ce qui compte le plus pour toi…', [
    Answer('La paix intérieure', 'ocean'),
    Answer('La réussite', 'flamme'),
    Answer('La stabilité et la confiance', 'arbre'),
    Answer('La liberté', 'vent'),
  ]),
  Question('Dans un nouveau groupe de travail…', [
    Answer('Tu observes, puis tu t\'ouvres doucement', 'ocean'),
    Answer('Tu prends naturellement la direction', 'flamme'),
    Answer('Tu t\'assures que tout est bien organisé', 'arbre'),
    Answer('Tu proposes des idées nouvelles', 'vent'),
  ]),
  Question('Tu rêves ton avenir comme…', [
    Answer('Une vie douce et harmonieuse', 'ocean'),
    Answer('Un grand accomplissement', 'flamme'),
    Answer('Une vie solide construite pas à pas', 'arbre'),
    Answer('Une vie pleine de découvertes', 'vent'),
  ]),
];
