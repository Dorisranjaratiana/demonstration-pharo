"
Patient représente un patient dans le système médical avec ses informations personnelles (nom, prénom, âge, sexe, numéro de sécurité sociale), ses antécédents médicaux et ses allergies.

Cette classe fait partie du modèle métier du formulaire médical adaptatif.
"
Class {
	#name : 'Patient',
	#superclass : 'Object',
	#instVars : [
		'nom',
		'prenom',
		'age',
		'sexe',
		'numeroSecuriteSociale',
		'antecedents',
		'allergies'
	],
	#category : 'AdaptiveInterface-Model',
	#package : 'AdaptiveInterface-Model'
}

{ #category : 'accessing' }
Patient >> age [
	<category: 'accessing'>
	^ age
]

{ #category : 'accessing' }
Patient >> age: anInteger [
	<category: 'accessing'>
	age := anInteger
]

{ #category : 'operations' }
Patient >> ajouterAllergie: aString [
	<category: 'operations'>
	allergies add: aString
]

{ #category : 'operations' }
Patient >> ajouterAntecedent: aString [
	<category: 'operations'>
	antecedents add: aString
]

{ #category : 'accessing' }
Patient >> allergies [
	<category: 'accessing'>
	^ allergies
]

{ #category : 'accessing' }
Patient >> antecedents [
	<category: 'accessing'>
	^ antecedents
]

{ #category : 'initialization' }
Patient >> initialize [
	<category: 'initialization'>
	super initialize.
	antecedents := OrderedCollection new.
	allergies := OrderedCollection new
]

{ #category : 'accessing' }
Patient >> nom [
	<category: 'accessing'>
	^ nom
]

{ #category : 'accessing' }
Patient >> nom: aString [
	<category: 'accessing'>
	nom := aString
]

{ #category : 'operations' }
Patient >> nomComplet [
	<category: 'operations'>
	^ prenom , ' ' , nom
]

{ #category : 'accessing' }
Patient >> numeroSecuriteSociale [
	<category: 'accessing'>
	^ numeroSecuriteSociale
]

{ #category : 'accessing' }
Patient >> numeroSecuriteSociale: aString [
	<category: 'accessing'>
	numeroSecuriteSociale := aString
]

{ #category : 'accessing' }
Patient >> prenom [
	<category: 'accessing'>
	^ prenom
]

{ #category : 'accessing' }
Patient >> prenom: aString [
	<category: 'accessing'>
	prenom := aString
]

{ #category : 'accessing' }
Patient >> sexe [
	<category: 'accessing'>
	^ sexe
]

{ #category : 'accessing' }
Patient >> sexe: aString [
	<category: 'accessing'>
	sexe := aString
]
