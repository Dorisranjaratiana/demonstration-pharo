Class {
	#name : 'AdaptiveEngineTest',
	#superclass : 'TestCase',
	#category : 'AdaptiveInterface-Tests',
	#package : 'AdaptiveInterface-Tests'
}

{ #category : 'tests' }
AdaptiveEngineTest >> testContexteUrgence [
	<category: 'tests'>
	| context |
	context := UsageContext urgence.
	
	self assert: context estUrgence.
	self assert: context typeConsultation equals: #urgence
]

{ #category : 'tests' }
AdaptiveEngineTest >> testMoteurAppliqueRegles [
	<category: 'tests'>
	| engine user context |
	user := UserProfile etudiantMedecine.
	context := UsageContext consultationNormale.
	
	engine := AdaptiveEngine new
		utilisateur: user;
		contexte: context;
		yourself.
	engine ajouterRegle: AdaptationRule regleEtudiantNovice.
	
	self assert: engine regles size equals: 1.
	self assert: engine historique isEmpty
]

{ #category : 'tests' }
AdaptiveEngineTest >> testPatientCreation [
	<category: 'tests'>
	| patient |
	patient := Patient new
		nom: 'Rakoto';
		prenom: 'Lova';
		age: 17;
		yourself.
	
	self assert: patient nom equals: 'Rakoto'.
	self assert: patient prenom equals: 'Lova'.
	self assert: patient nomComplet equals: 'Lova Rakoto'
]

{ #category : 'tests' }
AdaptiveEngineTest >> testRegleDeclenchee [
	<category: 'tests'>
	| regle user context |
	regle := AdaptationRule regleEtudiantNovice.
	user := UserProfile etudiantMedecine.
	context := UsageContext consultationNormale.
	
	self assert: (regle estDeclencheePour: user dans: context)
]

{ #category : 'tests' }
AdaptiveEngineTest >> testUserProfileEtudiant [
	<category: 'tests'>
	| user |
	user := UserProfile etudiantMedecine.
	
	self assert: user estNovice.
	self assert: user estEtudiant.
	self deny: user estExpert
]
