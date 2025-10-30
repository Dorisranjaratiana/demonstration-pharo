"
Consultation représente une consultation médicale avec un patient, incluant le motif, les symptômes observés, 
le diagnostic établi, le traitement prescrit et le type de consultation (première visite, suivi, urgence).

Cette classe fait partie du modèle métier du formulaire médical adaptatif.
"
Class {
	#name : 'Consultation',
	#superclass : 'Object',
	#instVars : [
		'patient',
		'dateConsultation',
		'motif',
		'symptomes',
		'diagnostic',
		'traitement',
		'typeConsultation'
	],
	#category : 'AdaptiveInterface-Model',
	#package : 'AdaptiveInterface-Model'
}

{ #category : 'operations' }
Consultation >> ajouterSymptome: aString [
	<category: 'operations'>
	symptomes add: aString
]

{ #category : 'accessing' }
Consultation >> dateConsultation [
	<category: 'accessing'>
	^ dateConsultation
]

{ #category : 'accessing' }
Consultation >> diagnostic [
	<category: 'accessing'>
	^ diagnostic
]

{ #category : 'accessing' }
Consultation >> diagnostic: aString [
	<category: 'accessing'>
	diagnostic := aString
]

{ #category : 'initialization' }
Consultation >> initialize [
	<category: 'initialization'>
	super initialize.
	dateConsultation := DateAndTime now.
	symptomes := OrderedCollection new.
	typeConsultation := #suivi
]

{ #category : 'accessing' }
Consultation >> motif [
	<category: 'accessing'>
	^ motif
]

{ #category : 'accessing' }
Consultation >> motif: aString [
	<category: 'accessing'>
	motif := aString
]

{ #category : 'accessing' }
Consultation >> patient [
	<category: 'accessing'>
	^ patient
]

{ #category : 'accessing' }
Consultation >> patient: aPatient [
	<category: 'accessing'>
	patient := aPatient
]

{ #category : 'accessing' }
Consultation >> symptomes [
	<category: 'accessing'>
	^ symptomes
]

{ #category : 'accessing' }
Consultation >> traitement [
	<category: 'accessing'>
	^ traitement
]

{ #category : 'accessing' }
Consultation >> traitement: aString [
	<category: 'accessing'>
	traitement := aString
]

{ #category : 'accessing' }
Consultation >> typeConsultation [
	<category: 'accessing'>
	^ typeConsultation
]

{ #category : 'accessing' }
Consultation >> typeConsultation: aSymbol [
	<category: 'accessing'>
	typeConsultation := aSymbol
]
