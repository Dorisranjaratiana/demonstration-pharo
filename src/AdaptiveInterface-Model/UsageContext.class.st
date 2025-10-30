"
UsageContext représente la composante C (Contexte) du modèle I = (U, C, A, R).

Il décrit le contexte d'utilisation avec le type de consultation, le niveau d'urgence, le lieu d'utilisation et la charge de travail actuelle.

Cette classe influence les règles d'adaptation qui seront déclenchées.
"
Class {
	#name : 'UsageContext',
	#superclass : 'Object',
	#instVars : [
		'typeConsultation',
		'urgence',
		'lieu',
		'dateHeure',
		'charge'
	],
	#category : 'AdaptiveInterface-Model',
	#package : 'AdaptiveInterface-Model'
}

{ #category : 'instance creation' }
UsageContext class >> consultationNormale [
	<category: 'instance creation'>
	^ self new
		typeConsultation: #suivi;
		urgence: false;
		lieu: #cabinet;
		charge: #normale;
		yourself
]

{ #category : 'instance creation' }
UsageContext class >> urgence [
	<category: 'instance creation'>
	^ self new
		typeConsultation: #urgence;
		urgence: true;
		lieu: #hopital;
		charge: #elevee;
		yourself
]

{ #category : 'accessing' }
UsageContext >> charge [
	<category: 'accessing'>
	^ charge
]

{ #category : 'accessing' }
UsageContext >> charge: aSymbol [
	<category: 'accessing'>
	charge := aSymbol
]

{ #category : 'accessing' }
UsageContext >> dateHeure [
	<category: 'accessing'>
	^ dateHeure
]

{ #category : 'testing' }
UsageContext >> estChargeElevee [
	<category: 'testing'>
	^ charge = #elevee
]

{ #category : 'testing' }
UsageContext >> estUrgence [
	<category: 'testing'>
	^ urgence
]

{ #category : 'initialization' }
UsageContext >> initialize [
	<category: 'initialization'>
	super initialize.
	dateHeure := DateAndTime now.
	urgence := false.
	typeConsultation := #suivi.
	lieu := #cabinet.
	charge := #normale
]

{ #category : 'accessing' }
UsageContext >> lieu [
	<category: 'accessing'>
	^ lieu
]

{ #category : 'accessing' }
UsageContext >> lieu: aSymbol [
	<category: 'accessing'>
	lieu := aSymbol
]

{ #category : 'accessing' }
UsageContext >> typeConsultation [
	<category: 'accessing'>
	^ typeConsultation
]

{ #category : 'accessing' }
UsageContext >> typeConsultation: aSymbol [
	<category: 'accessing'>
	typeConsultation := aSymbol
]

{ #category : 'accessing' }
UsageContext >> urgence [
	<category: 'accessing'>
	^ urgence
]

{ #category : 'accessing' }
UsageContext >> urgence: aBoolean [
	<category: 'accessing'>
	urgence := aBoolean
]
