"
InterfaceAdaptation représente la composante A (Adaptation/Action) du modèle I = (U, C, A, R).

Elle décrit une action concrète de transformation de l'interface (ajouter/supprimer un widget, modifier un label, changer le layout, etc.) avec sa justification et son horodatage.

Chaque adaptation est tracée pour assurer la transparence et l'auditabilité du système.
"
Class {
	#name : 'InterfaceAdaptation',
	#superclass : 'Object',
	#instVars : [
		'typeAdaptation',
		'cible',
		'parametres',
		'justification',
		'timestamp'
	],
	#category : 'AdaptiveInterface-Model',
	#package : 'AdaptiveInterface-Model'
}

{ #category : 'accessing' }
InterfaceAdaptation >> cible [
	<category: 'accessing'>
	^ cible
]

{ #category : 'accessing' }
InterfaceAdaptation >> cible: anObject [
	<category: 'accessing'>
	cible := anObject
]

{ #category : 'initialization' }
InterfaceAdaptation >> initialize [
	<category: 'initialization'>
	super initialize.
	timestamp := DateAndTime now.
	parametres := Dictionary new
]

{ #category : 'accessing' }
InterfaceAdaptation >> justification [
	<category: 'accessing'>
	^ justification
]

{ #category : 'accessing' }
InterfaceAdaptation >> justification: aString [
	<category: 'accessing'>
	justification := aString
]

{ #category : 'accessing' }
InterfaceAdaptation >> parametres [
	<category: 'accessing'>
	^ parametres
]

{ #category : 'accessing' }
InterfaceAdaptation >> timestamp [
	<category: 'accessing'>
	^ timestamp
]

{ #category : 'accessing' }
InterfaceAdaptation >> typeAdaptation [
	<category: 'accessing'>
	^ typeAdaptation
]

{ #category : 'accessing' }
InterfaceAdaptation >> typeAdaptation: aSymbol [
	<category: 'accessing'>
	typeAdaptation := aSymbol
]
