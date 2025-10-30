"
AdaptiveEngine est le moteur réflexif central du système.

Il implémente le cycle en 4 phases :
1. OBSERVER : identifier les règles dont la condition (IF) est satisfaite
2. DÉCIDER : trier les règles applicables par priorité
3. ADAPTER : appliquer les actions (THEN) des règles
4. JUSTIFIER : enregistrer l'historique avec les justifications (BECAUSE)

Le moteur est capable d'introspection (analyserRegles) et de modification dynamique (modifierPriorite:vers:).
"
Class {
	#name : 'AdaptiveEngine',
	#superclass : 'Object',
	#instVars : [
		'regles',
		'historique',
		'utilisateur',
		'contexte'
	],
	#category : 'AdaptiveInterface-Engine',
	#package : 'AdaptiveInterface-Engine'
}

{ #category : 'printing' }
AdaptiveEngine >> afficherHistorique [
	<category: 'printing'>
	^ String streamContents: [ :stream |
		stream nextPutAll: '=== HISTORIQUE DES ADAPTATIONS ==='; cr.
		historique do: [ :entry |
			stream 
				nextPutAll: (entry at: #timestamp) asString; 
				nextPutAll: ' - ';
				nextPutAll: (entry at: #regle);
				cr;
				nextPutAll: '  BECAUSE: ';
				nextPutAll: (entry at: #justification);
				cr; cr ] ]
]

{ #category : 'operations' }
AdaptiveEngine >> ajouterRegle: uneRegle [
	<category: 'operations'>
	regles add: uneRegle
]

{ #category : 'introspection' }
AdaptiveEngine >> analyserRegles [
	<category: 'introspection'>
	"Réflexivité : le moteur s'analyse lui-même"
	^ String streamContents: [ :s |
		s nextPutAll: '=== ANALYSE RÉFLEXIVE DU MOTEUR ==='; cr; cr.
		s nextPutAll: 'Nombre de règles : '; print: regles size; cr; cr.
		regles do: [ :regle |
			s nextPutAll: '┌─ RÈGLE : '; nextPutAll: regle nom; cr.
			s nextPutAll: '│ Priorité : '; print: regle priorite; cr.
			s nextPutAll: '│ Condition : '; print: regle condition; cr.
			s nextPutAll: '│ Justification : '; nextPutAll: regle justification; cr.
			s nextPutAll: '└─────────────────────────────────'; cr; cr ] ]
]

{ #category : 'operations' }
AdaptiveEngine >> appliquerRegles: uneInterface [
	<category: 'operations'>
	| reglesApplicables adaptations |
	
	"1. OBSERVER - Identifier les règles déclenchées"
	reglesApplicables := regles select: [ :regle | 
		regle estDeclencheePour: utilisateur dans: contexte ].
	
	"2. DÉCIDER - Trier par priorité"
	reglesApplicables := reglesApplicables 
		sorted: [ :a :b | a priorite > b priorite ].
	
	"3. ADAPTER - Appliquer les actions"
	adaptations := reglesApplicables collect: [ :regle |
		regle appliquerSur: uneInterface pour: utilisateur dans: contexte ].
	
	"4. JUSTIFIER - Enregistrer l'historique avec BECAUSE"
	reglesApplicables do: [ :regle |
		self enregistrerJustification: regle ].
	
	^ adaptations
]

{ #category : 'accessing' }
AdaptiveEngine >> contexte [
	<category: 'accessing'>
	^ contexte
]

{ #category : 'accessing' }
AdaptiveEngine >> contexte: unUsageContext [
	<category: 'accessing'>
	contexte := unUsageContext
]

{ #category : 'private' }
AdaptiveEngine >> enregistrerJustification: uneRegle [
	<category: 'private'>
	historique add: (Dictionary new
		at: #timestamp put: DateAndTime now;
		at: #regle put: uneRegle nom;
		at: #justification put: uneRegle justification;
		yourself)
]

{ #category : 'private' }
AdaptiveEngine >> enregistrerModification: uneDescription [
	<category: 'private'>
	historique add: (Dictionary new
		at: #timestamp put: DateAndTime now;
		at: #type put: #modification;
		at: #description put: uneDescription;
		yourself)
]

{ #category : 'accessing' }
AdaptiveEngine >> historique [
	<category: 'accessing'>
	^ historique
]

{ #category : 'initialization' }
AdaptiveEngine >> initialize [
	<category: 'initialization'>
	super initialize.
	regles := OrderedCollection new.
	historique := OrderedCollection new
]

{ #category : 'operations' }
AdaptiveEngine >> modifierPriorite: uneRegle vers: nouvellePriorite [
	<category: 'operations'>
	| anciennePriorite |
	anciennePriorite := uneRegle priorite.
	uneRegle priorite: nouvellePriorite.
	
	self enregistrerModification: 
		'Priorité de "' , uneRegle nom , '" changée de ' , 
		anciennePriorite asString , ' vers ' , 
		nouvellePriorite asString
]

{ #category : 'accessing' }
AdaptiveEngine >> regles [
	<category: 'accessing'>
	^ regles
]

{ #category : 'accessing' }
AdaptiveEngine >> utilisateur [
	<category: 'accessing'>
	^ utilisateur
]

{ #category : 'accessing' }
AdaptiveEngine >> utilisateur: unUserProfile [
	<category: 'accessing'>
	utilisateur := unUserProfile
]
