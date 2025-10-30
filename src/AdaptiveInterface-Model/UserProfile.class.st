"
UserProfile représente la composante U (Utilisateur) du modèle I = (U, C, A, R).

Il décrit le profil d'un utilisateur avec son rôle (médecin, étudiant, infirmier), son niveau d'expertise (novice, intermédiaire, expert), son expérience et ses préférences personnalisées.

Cette classe est essentielle pour déterminer quelle interface adaptative afficher.

"
Class {
	#name : 'UserProfile',
	#superclass : 'Object',
	#instVars : [
		'nom',
		'role',
		'niveau',
		'experience',
		'preferences'
	],
	#category : 'AdaptiveInterface-Model',
	#package : 'AdaptiveInterface-Model'
}

{ #category : 'instance creation' }
UserProfile class >> etudiantMedecine [
	<category: 'instance creation'>
	^ self new
		nom: 'Étudiant';
		role: #etudiant;
		niveau: #novice;
		experience: 1;
		yourself
]

{ #category : 'instance creation' }
UserProfile class >> infirmier [
	<category: 'instance creation'>
	^ self new
		nom: 'Infirmier(ère)';
		role: #infirmier;
		niveau: #intermediaire;
		experience: 5;
		yourself
]

{ #category : 'instance creation' }
UserProfile class >> medecinExperimente [
	<category: 'instance creation'>
	^ self new
		nom: 'Dr. Martin';
		role: #medecin;
		niveau: #expert;
		experience: 15;
		yourself
]

{ #category : 'testing' }
UserProfile >> estEtudiant [
	<category: 'testing'>
	^ role = #etudiant
]

{ #category : 'testing' }
UserProfile >> estExpert [
	<category: 'testing'>
	^ niveau = #expert
]

{ #category : 'testing' }
UserProfile >> estInfirmier [
	<category: 'testing'>
	^ role = #infirmier
]

{ #category : 'testing' }
UserProfile >> estIntermediaire [
	<category: 'testing'>
	^ niveau = #intermediaire
]

{ #category : 'testing' }
UserProfile >> estMedecin [
	<category: 'testing'>
	^ role = #medecin
]

{ #category : 'testing' }
UserProfile >> estNovice [
	<category: 'testing'>
	^ niveau = #novice
]

{ #category : 'accessing' }
UserProfile >> experience [
	<category: 'accessing'>
	^ experience
]

{ #category : 'accessing' }
UserProfile >> experience: anInteger [
	<category: 'accessing'>
	experience := anInteger
]

{ #category : 'initialization' }
UserProfile >> initialize [
	<category: 'initialization'>
	super initialize.
	preferences := Dictionary new.
	niveau := #novice
]

{ #category : 'accessing' }
UserProfile >> niveau [
	<category: 'accessing'>
	^ niveau
]

{ #category : 'accessing' }
UserProfile >> niveau: aSymbol [
	<category: 'accessing'>
	niveau := aSymbol
]

{ #category : 'accessing' }
UserProfile >> nom [
	<category: 'accessing'>
	^ nom
]

{ #category : 'accessing' }
UserProfile >> nom: aString [
	<category: 'accessing'>
	nom := aString
]

{ #category : 'accessing' }
UserProfile >> preferences [
	<category: 'accessing'>
	^ preferences
]

{ #category : 'accessing' }
UserProfile >> role [
	<category: 'accessing'>
	^ role
]

{ #category : 'accessing' }
UserProfile >> role: aSymbol [
	<category: 'accessing'>
	role := aSymbol
]
