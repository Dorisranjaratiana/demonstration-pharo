"
BaseConsultationPresenter est l'interface Spec2 de base pour la saisie d'une consultation médicale.

Elle affiche les champs standard (nom, prénom, âge, motif, diagnostic, traitement) sans adaptation particulière.

Cette interface sert de point de départ avant l'application des règles d'adaptation par le moteur AdaptiveEngine.
"
Class {
	#name : 'BaseConsultationPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'patient',
		'consultation',
		'nomInput',
		'prenomInput',
		'ageInput',
		'motifInput',
		'diagnosticInput',
		'traitementInput',
		'saveButton'
	],
	#category : 'AdaptiveInterface-Presenters',
	#package : 'AdaptiveInterface-Presenters'
}

{ #category : 'layout' }
BaseConsultationPresenter >> defaultLayout [
	<category: 'initialization'>
	^ SpBoxLayout newTopToBottom
		spacing: 10;
		add: 'Informations Patient' height: 30;
		add: (SpBoxLayout newLeftToRight
			add: 'Nom:' width: 80;
			add: nomInput;
			yourself) height: 40;
		add: (SpBoxLayout newLeftToRight
			add: 'Prénom:' width: 80;
			add: prenomInput;
			yourself) height: 40;
		add: (SpBoxLayout newLeftToRight
			add: 'Âge:' width: 80;
			add: ageInput;
			yourself) height: 40;
		add: 'Consultation' height: 30;
		add: (SpBoxLayout newLeftToRight
			add: 'Motif:' width: 80;
			add: motifInput;
			yourself) height: 40;
		add: 'Diagnostic:' height: 30;
		add: diagnosticInput;
		add: 'Traitement:' height: 30;
		add: traitementInput;
		add: saveButton height: 40;
		yourself
]

{ #category : 'initialization' }
BaseConsultationPresenter >> initializePresenters [
	<category: 'initialization'>
	patient := Patient new.
	consultation := Consultation new patient: patient.
	
	nomInput := self newTextInput placeholder: 'Nom'.
	prenomInput := self newTextInput placeholder: 'Prénom'.
	ageInput := self newNumberInput 
		placeholder: 'Âge';
		minimum: 0;
		maximum: 120.
	
	motifInput := self newTextInput placeholder: 'Motif de consultation'.
	diagnosticInput := self newText placeholder: 'Diagnostic'.
	traitementInput := self newText placeholder: 'Traitement prescrit'.
	
	saveButton := self newButton 
		label: 'Enregistrer';
		action: [ self sauvegarderConsultation ]
]

{ #category : 'initialization' }
BaseConsultationPresenter >> sauvegarderConsultation [
	<category: 'actions'>
	patient nom: nomInput text.
	patient prenom: prenomInput text.
	patient age: ageInput number.
	consultation motif: motifInput text.
	consultation diagnostic: diagnosticInput text.
	consultation traitement: traitementInput text.
	
	self inform: 'Consultation enregistrée pour ' , patient nomComplet
]
