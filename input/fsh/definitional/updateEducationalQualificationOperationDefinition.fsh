Instance: Practitioner-update-educational-qualification
InstanceOf: OperationDefinition
Description: "A custom operation which adds, replaces, or removes a practitioner's educational qualifications."
Usage: #definition

* url = "https://hpi-ig.hip.digital.health.nz/OperationDefinition/practitioner-update-educational-qualification"
* version = "1.0.0"
* name = "Update Educational Qualification"
* title = "Updates a practitioner's educational qualifications"
* status = #draft
* kind = #operation
* experimental = false
* date = "2026-10-07T00:00:00+12:00"
* publisher = "Te Whatu Ora"
* contact.telecom.system = #email
* contact.telecom.value = "integration@health.govt.nz"
* description = "Adds, replaces, or removes educational qualifications from a Practitioner record by applying one or more validated qualification change items."
* affectsState = true
* code = #"practitioner-update-educational-qualification"
* comment = "The cpn and version-id are validated, the caller context is checked, and each repeated educational-qualification item is validated and applied before the Practitioner record is updated."
* resource = #Practitioner
* system = false
* type = false
* instance = true

* parameter[+].name = #"cpn"
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "The live hpi-person-id (CPN)"
* parameter[=].type = #string

* parameter[+].name = #"version-id"
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "The current Practitioner record version number"
* parameter[=].type = #string

* parameter[+].name = #"ra-identifier"
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "The Responsible Authority identifier for the caller. Required for all permitted callers and must match the authenticated RA context."
* parameter[=].type = #string

* parameter[+].name = #"educational-qualification"
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "*"
* parameter[=].documentation = "One qualification change item. Repeat this parameter for each item; its parts describe the action and qualification fields."

* parameter[=].part[+].name = #"action"
* parameter[=].part[=].use = #in
* parameter[=].part[=].min = 1
* parameter[=].part[=].max = "1"
* parameter[=].part[=].documentation = "The action to apply: add, replace or remove."
* parameter[=].part[=].type = #code

* parameter[=].part[+].name = #"id"
* parameter[=].part[=].use = #in
* parameter[=].part[=].min = 0
* parameter[=].part[=].max = "1"
* parameter[=].part[=].documentation = "The existing HPI educational qualification identifier. Not used for add; required for replace and remove. HPI assigns an identifier to each added qualification."
* parameter[=].part[=].type = #string

* parameter[=].part[+].name = #"fullname"
* parameter[=].part[=].use = #in
* parameter[=].part[=].min = 0
* parameter[=].part[=].max = "1"
* parameter[=].part[=].documentation = "The full name of the educational qualification. Required for add and replace (maximum 255 characters)."
* parameter[=].part[=].type = #string

* parameter[=].part[+].name = #"shortname"
* parameter[=].part[=].use = #in
* parameter[=].part[=].min = 0
* parameter[=].part[=].max = "1"
* parameter[=].part[=].documentation = "The abbreviated qualification name. Required for add and replace (maximum 20 characters)."
* parameter[=].part[=].type = #string

* parameter[=].part[+].name = #"year"
* parameter[=].part[=].use = #in
* parameter[=].part[=].min = 0
* parameter[=].part[=].max = "1"
* parameter[=].part[=].documentation = "A FHIR date for the year awarded. Required for add and replace; the year must be no later than the current year and no more than 90 years earlier."
* parameter[=].part[=].type = #date

* parameter[=].part[+].name = #"institution"
* parameter[=].part[=].use = #in
* parameter[=].part[=].min = 0
* parameter[=].part[=].max = "1"
* parameter[=].part[=].documentation = "The institution or training provider that issued the qualification. Required for add and replace (maximum 255 characters)."
* parameter[=].part[=].type = #string

* parameter[=].part[+].name = #"city"
* parameter[=].part[=].use = #in
* parameter[=].part[=].min = 0
* parameter[=].part[=].max = "1"
* parameter[=].part[=].documentation = "The city where the institution is located. Required for add and replace (maximum 100 characters)."
* parameter[=].part[=].type = #string

* parameter[=].part[+].name = #"country"
* parameter[=].part[=].use = #in
* parameter[=].part[=].min = 0
* parameter[=].part[=].max = "1"
* parameter[=].part[=].documentation = "The country where the institution is located, using a valid ISO alpha-2 country code. Required for add and replace."
* parameter[=].part[=].type = #code

* parameter[+].name = #"Practitioner"
* parameter[=].use = #out
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].documentation = "The updated Practitioner resource"
* parameter[=].type = #Practitioner

* parameter[+].name = #"failure"
* parameter[=].use = #out
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].documentation = "Error response"
* parameter[=].type = #OperationOutcome
