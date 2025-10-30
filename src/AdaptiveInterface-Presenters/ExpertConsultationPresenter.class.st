"
ExpertConsultationPresenter est l'interface Spec2 adaptée pour les utilisateurs experts (médecins expérimentés).

Elle hérite de BaseConsultationPresenter et ajoute :
- Un bouton d'accès rapide à l'historique patient
- L'affichage des raccourcis clavier
- Un espacement réduit pour la compacité
- Aucune aide intrusive

Cette interface est générée par la règle regleMedecinExpert.
"
Class {
	#name : 'ExpertConsultationPresenter',
	#superclass : 'BaseConsultationPresenter',
	#instVars : [
		'historiqueButton',
		'raccourcisLabel'
	],
	#category : 'AdaptiveInterface-Presenters',
	#package : 'AdaptiveInterface-Presenters'
}

{ #category : 'initialization' }
ExpertConsultationPresenter >> afficherHistorique [
	<category: 'actions'>
	self inform: 'Historique patient : Consultations précédentes...'
]

{ #category : 'layout' }
ExpertConsultationPresenter >> defaultLayout [
	<category: 'initialization'>
	^ SpBoxLayout newTopToBottom
		spacing: 5;
		add: (SpBoxLayout newLeftToRight
			add: historiqueButton width: 120;
			add: raccourcisLabel;
			yourself) height: 35;
		add: super defaultLayout;
		yourself
]

{ #category : 'initialization' }
ExpertConsultationPresenter >> initializePresenters [
	<category: 'initialization'>
	super initializePresenters.
	
	historiqueButton := self newButton
		label: '📊 Historique';
		action: [ self afficherHistorique ].
	
	raccourcisLabel := self newLabel
		label: 'Ctrl+S: Enregistrer | Ctrl+H: Historique'
]
