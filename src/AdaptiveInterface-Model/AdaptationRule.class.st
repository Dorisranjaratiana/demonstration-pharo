"
AdaptationRule représente la composante R (Règle) du modèle I = (U, C, A, R).

Chaque règle est structurée selon le pattern IF–THEN–BECAUSE :
- IF : condition évaluant (U, C)
- THEN : action d'adaptation à appliquer
- BECAUSE : justification explicite en langage naturel

Les règles ont une priorité qui détermine l'ordre d'application.
"
Class {
	#name : 'AdaptationRule',
	#superclass : 'Object',
	#instVars : [
		'nom',
		'condition',
		'action',
		'justification',
		'priorite'
	],
	#category : 'AdaptiveInterface-Model',
	#package : 'AdaptiveInterface-Model'
}

{ #category : 'examples' }
AdaptationRule class >> creerReglePersonnalisee: unUtilisateur [
	<category: 'examples'>
	"Meta-réflexivité : créer dynamiquement une nouvelle règle"
	| nouvelleRegle |
	
	nouvelleRegle := self new
		nom: 'Règle personnalisée pour ' , unUtilisateur nom;
		condition: [ :user :context | user nom = unUtilisateur nom ];
		action: [ :interface :user :context |
			"Appliquer les préférences apprises"
			interface backgroundColor: (user preferences 
				at: #couleurInterface 
				ifAbsent: [ Color white ]).
			interface ];
		justification: 'Règle générée automatiquement après analyse du comportement de ' , unUtilisateur nom;
		priorite: 25;
		yourself.
	
	"Enregistrer la nouvelle règle"
	Transcript 
    show: 'Règle créée : ';
    show: nouvelleRegle nom;
    cr.
	
	^ nouvelleRegle
]

{ #category : 'examples' }
AdaptationRule class >> metaRegleApprentissage [
	<category: 'examples'>
	^ self new
		nom: 'Apprentissage automatique de préférences';
		condition: [ :user :context | user experience > 10 ];
		action: [ :interface :user :context |
			"Analyser l'historique et créer une nouvelle règle"
			self creerReglePersonnalisee: user.
			interface ];
		justification: 'Après 10 utilisations, le système apprend les préférences de l''utilisateur et génère automatiquement une règle adaptée.';
		priorite: 15;
		yourself
]

{ #category : 'examples' }
AdaptationRule class >> regleEtudiantNovice [
	<category: 'examples'>
	^ self new
		nom: 'Interface guidée pour novice';
		condition: [ :user :context | user estNovice and: [ user estEtudiant ] ];
		action: [ :interface :user :context | interface ];
		justification: 'Les étudiants en médecine ont besoin de guidage explicite.';
		priorite: 20;
		yourself
]

{ #category : 'examples' }
AdaptationRule class >> regleMedecinExpert [
	<category: 'examples'>
	^ self new
		nom: 'Interface experte pour médecin';
		condition: [ :user :context | user estExpert and: [ user estMedecin ] ];
		action: [ :interface :user :context | interface ];
		justification: 'Les médecins expérimentés privilégient l''efficacité.';
		priorite: 20;
		yourself
]

{ #category : 'examples' }
AdaptationRule class >> regleUrgence [
	<category: 'examples'>
	^ self new
		nom: 'Mode urgence';
		condition: [ :user :context | context estUrgence ];
		action: [ :interface :user :context | interface ];
		justification: 'En situation d''urgence, réduire la charge cognitive.';
		priorite: 30;
		yourself
]

{ #category : 'accessing' }
AdaptationRule >> action [
	<category: 'accessing'>
	^ action
]

{ #category : 'accessing' }
AdaptationRule >> action: aBlock [
	<category: 'accessing'>
	action := aBlock
]

{ #category : 'evaluating' }
AdaptationRule >> appliquerSur: uneInterface pour: unUtilisateur dans: unContexte [
	<category: 'evaluating'>
	^ action value: uneInterface value: unUtilisateur value: unContexte
]

{ #category : 'accessing' }
AdaptationRule >> condition [
	<category: 'accessing'>
	^ condition
]

{ #category : 'accessing' }
AdaptationRule >> condition: aBlock [
	<category: 'accessing'>
	condition := aBlock
]

{ #category : 'evaluating' }
AdaptationRule >> estDeclencheePour: unUtilisateur dans: unContexte [
	<category: 'evaluating'>
	^ condition value: unUtilisateur value: unContexte
]

{ #category : 'printing' }
AdaptationRule >> expliquer [
	<category: 'printing'>
	^ 'IF condition THEN action BECAUSE ' , justification
]

{ #category : 'initialization' }
AdaptationRule >> initialize [
	<category: 'initialization'>
	super initialize.
	priorite := 10
]

{ #category : 'accessing' }
AdaptationRule >> justification [
	<category: 'accessing'>
	^ justification
]

{ #category : 'accessing' }
AdaptationRule >> justification: aString [
	<category: 'accessing'>
	justification := aString
]

{ #category : 'accessing' }
AdaptationRule >> nom [
	<category: 'accessing'>
	^ nom
]

{ #category : 'accessing' }
AdaptationRule >> nom: aString [
	<category: 'accessing'>
	nom := aString
]

{ #category : 'accessing' }
AdaptationRule >> priorite [
	<category: 'accessing'>
	^ priorite
]

{ #category : 'accessing' }
AdaptationRule >> priorite: anInteger [
	<category: 'accessing'>
	priorite := anInteger
]
