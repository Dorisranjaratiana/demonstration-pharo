"
NoviceConsultationPresenter est l'interface Spec2 adaptée pour les utilisateurs novices (étudiants en médecine).

Elle hérite de BaseConsultationPresenter et ajoute :
- Un panneau d'aide contextuelle explicite
- Des suggestions de diagnostics courants
- Un espacement augmenté pour la lisibilité

Cette interface est générée par la règle regleEtudiantNovice.
"
Class {
	#name : 'NoviceConsultationPresenter',
	#superclass : 'BaseConsultationPresenter',
	#instVars : [
		'aidePanel',
		'suggestionsPanel'
	],
	#category : 'AdaptiveInterface-Presenters',
	#package : 'AdaptiveInterface-Presenters'
}

{ #category : 'layout' }
NoviceConsultationPresenter >> defaultLayout [
	<category: 'initialization'>
	^ SpBoxLayout newTopToBottom
		spacing: 15;
		add: aidePanel height: 50;
		add: super defaultLayout;
		add: suggestionsPanel height: 40;
		yourself
]

{ #category : 'initialization' }
NoviceConsultationPresenter >> initializePresenters [
	<category: 'initialization'>
	super initializePresenters.
	
	aidePanel := self newLabel 
		label: '💡 AIDE : Remplissez d''abord les informations du patient, puis décrivez le motif de consultation.'.
	
	suggestionsPanel := self newLabel
		label: '📋 SUGGESTIONS : Diabète, Hypertension, Grippe...'
]
