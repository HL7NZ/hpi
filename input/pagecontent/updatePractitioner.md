

### Update Practitioner Overview

The update Practitioner operations allow an authorised user to update a person's details on the HPI. The operations are broken down into four custom update operations:

* **Update-core** - To update name, birthdate and death-date
* **Update-personal-details** - To update gender, ethnicity and languages
* **Update-educational-qualifications** - To update educational qualifications
* **Update-registration** - To update registration details (APC, scope of practice etc.)

### Update-core

* Allows an authorised user to update a person's core details
  * name
  * birthdate
  * death-date

<div>
{% include update-practitioner-core.svg %}
</div>

**Update-core processing steps:**

1. The user provides updated core details
2. The integrating application sends an HTTP Post request using the $update-core operation to the HPI E.g. Post<Endpoint>/Practitioner/$update-core
3. The request is validated - ALT: Validation failure. Operation Outcome resource returned
4. The core details are updated
5. The updated record is returned with an HTTP 200 ok response
6. The integrating application displays the updated details to the user

<h3>In Parameters</h3>
<table>
<style>
table, th, td {
  border: 1px solid black;
  border-collapse: collapse;
}
</style>
<tr><th> Parameter name </th>
<th> Mandatory / Optional </th>
<th> Description </th></tr>

<tr><td> cpn </td>
<td> Mandatory </td>
<td> The hpi-person-id (cpn) </td></tr>

<tr><td> version-id </td>
<td> Mandatory </td>
<td> The current Practitioner record version number </td></tr>
 
<tr><td> ra-identifier </td>
<td> * Mandatory for an RA update </td>
<td> The RA identifier </td></tr>

<tr><td> name </td>
<td> Optional </td>
<td> An update replaces the full set of name attributes (use, prefix, given, family) </td></tr>

<tr><td> death-date </td>
<td> Optional </td>
<td> The date of death, can only be set by an admin user </td></tr>

<tr><td> birth-date </td>
<td> Optional </td>
<td> The birthdate, can only be set by an admin user </td></tr>
</table>

* Behaviour:
  * The hpi-person-id (cpn) is validated
  * The Practitioner version-id is validated
  * The parameters are validated

* update-core example request:

```  
{
"resourceType":"Parameters",
  "parameter":[
    {
      "name":"cpn",
      "valueString":"99ZZRT"
    },    {
      "name":"version-id",
      "valueString":"29450"
    },
    {
      "name":"ra-identifier",
      "valueString":"998877"
    },
    {
      "name":"name",
        "valueHumanName":
           {
             "use":"official",
             "family":"FhirClientPractitionerUpdateIntegrationTest",
             "given":
                 ["updateNrPractitioner"]
           }
    },
    {
      "name":"death-date",
      "valueDate":"2021-11-11"
    },
    {
      "name":"birth-date",
      "valueDate":"1990-12-31"
    }
  ]
}

```


#### Update-core Rules and Errors

[For Request rules and errors click here](/general.html#request-rules-and-errors)

* **Practitioner update rules**
  * A Practitioner update must include a valid hpi-person-id
  * A Practitioner update must include the official hpi-person-id
  * A Practitioner update must include the latest version-id for the practitioner record
  * An RA must include their RA identifier and can only update records for their own Practitioners

* _Practitioner update errors_

* **Practitioner update-core 'name' rules**
  * All name rules in [add request apply](/addPractitioner.html#add-practitioner-rules-and-errors) and,
  * Cannot update a name to name use = old
  * If a usual or official name is replaced the previous name/s will be returned as name use old
  * Cannot add a name that has been deleted by Te Whatu Ora

* _Practitioner update-core 'name' errors_


* **Practitioner update-core 'birthdate' rules**
  * All birthdate rules in add request apply and,
  * An update will replace the current birthdate.

* _Practitioner update-core 'birthdate' errors_
 

* **Practitioner update-core 'death-date' rules**
  * death-date must be a complete date and formatted YYYY-MM-DD
  * death-date cannot be a future date
  * death-date must be greater than birthdate
  * An update will replace the current death-date.

* _Practitioner update-core 'death-date' errors_



### Update-personal-details

The `$update-personal-details` operation updates a Practitioner's gender,
ethnicity and communication languages. It is a type-level operation invoked
with HTTP `POST` at `[base]/Practitioner/$update-personal-details`.

The caller must have Practitioner update authorization. RA callers must
provide their RA identifier, which must be valid for the Practitioner. The
operation validates the CPN and current version before applying an update.
All supplied personal-detail values are validated before persistence; a
rejected request does not partially update the record. A successful update
returns the updated Practitioner.

#### Input parameters

| Parameter | Type | Cardinality | Description |
| --- | --- | --- | --- |
| `cpn` | `string` | 1..1 | The HPI person identifier. |
| `version-id` | `string` | 1..1 | The current Practitioner version identifier. A stale version is rejected. |
| `ra-identifier` | `string` | 0..1 | Required for an RA update; identifies the RA source for this Practitioner. |
| `gender` | `code` | 0..1 | FHIR AdministrativeGender code: `male`, `female`, `other` or `unknown`. |
| `ethnicity` | `code` | 0..6 | An ethnicity code from the HPI-bound NZ ethnicity value set. Repeated values replace the complete current set. |
| `language` | `code` | 0..10 | A language code from the HPI-bound language value set. Repeated values replace the complete current set. |

Omitted parameters preserve their current values. An omitted gender leaves
gender unchanged; omitted ethnicity or language parameters leave their
respective collections unchanged. Supplying the same values does not create a
new version. The current operation parameter shape cannot distinguish an
omitted collection from an explicitly empty one, so it does not provide a way
to clear ethnicity or languages. Language preference flags are not accepted
by this operation.

Validation errors are returned as an `OperationOutcome` identifying the
invalid element where supported. Invalid terminology values are rejected;
stale versions return a conflict response. The operation makes no change when
all optional update parameters are absent.

#### Example request

```json
{
  "resourceType": "Parameters",
  "parameter": [
    { "name": "cpn", "valueString": "28AQGN" },
    { "name": "version-id", "valueString": "32718" },
    { "name": "ra-identifier", "valueString": "353542" },
    { "name": "gender", "valueCode": "female" },
    { "name": "ethnicity", "valueCode": "10000" },
    { "name": "ethnicity", "valueCode": "12116" },
    { "name": "language", "valueCode": "eng" },
    { "name": "language", "valueCode": "mri" }
  ]
}
```

The operation does not change file-upload demographic processing. Gender is
the FHIR `Practitioner.gender` element; it is not a separate sex field.

### Update-educational-qualification

* Allows an authorised Responsible Authority (RA) user to add, replace, or remove a practitioner’s educational qualifications. National Registration (NR) users cannot use this operation.
* This operation is invoked as a FHIR `Parameters` resource using an HTTP POST request to the HPI endpoint, for example: `POST <Endpoint>/Practitioner/$update-educational-qualification`

#### Overview

A practitioner’s educational qualifications are changed by sending the live CPN, the current record version, the caller’s `ra-identifier`, and one or more repeating `educational-qualification` items with an action of `add`, `replace`, or `remove`. The request is fully validated before persistence; if any item is invalid, none of the requested changes are applied. The response returns the updated Practitioner resource with the latest version identifier.

#### Update-educational-qualification processing steps

1. The user selects one or more educational qualification changes in the integrating application
2. The application sends an HTTP POST request to the HPI using the `$update-educational-qualification` operation
3. The HPI validates the CPN, `version-id`, and caller authorisation context before applying any change
4. Every `educational-qualification` item is checked for the correct action, required fields, valid values, and caller ownership where an existing qualification is changed or removed
5. Additions are created, replacements are recorded as a removal of the identified qualification and creation of a new one, and removals mark only the identified qualification as deleted; unrelated qualifications are unchanged
6. The updated Practitioner record is persisted and returned to the caller with HTTP 200
7. The integrating application stores the new version identifier and refreshes the practitioner view

<h3>In Parameters</h3>
<table>
<style>
table, th, td {
  border: 1px solid black;
  border-collapse: collapse;
}
</style>
<tr><th> Parameter name </th>
<th> Mandatory / Optional </th>
<th> Description </th></tr>

<tr><td> cpn </td>
<td> Mandatory </td>
<td> The live HPI person identifier (CPN) of the practitioner being updated. </td></tr>

<tr><td> version-id </td>
<td> Mandatory </td>
<td> The current Practitioner record version number. This is used to ensure the update is based on the current record state. </td></tr>

<tr><td> ra-identifier </td>
<td> Mandatory </td>
<td> The responsible authority identifier for the caller. Required for all permitted callers and must match the authenticated RA context. For `replace` and `remove`, the identified qualification must also belong to this RA. </td></tr>

<tr><td> educational-qualification </td>
<td> Mandatory </td>
<td> A repeating parameter containing one qualification change item. Each item includes an `action`, and for `replace`/`remove` it includes an `id`. </td></tr>

<tr><td> educational-qualification.action </td>
<td> Mandatory </td>
<td> The action to apply: `add`, `replace`, or `remove`. </td></tr>

<tr><td> educational-qualification.id </td>
<td> Mandatory for replace/remove </td>
<td> The existing educational qualification identifier on the Practitioner; it is not an array position. It is not used for `add` (HPI assigns the new identifier). For `replace` and `remove`, it must identify a qualification sourced from the caller’s RA. A replacement is returned with a new identifier. </td></tr>

<tr><td> educational-qualification.fullname </td>
<td> Mandatory for add/replace </td>
<td> The full name of the educational qualification (maximum 255 characters). </td></tr>

<tr><td> educational-qualification.shortname </td>
<td> Mandatory for add/replace </td>
<td> The abbreviated qualification name used where space is limited (maximum 20 characters). </td></tr>

<tr><td> educational-qualification.year </td>
<td> Mandatory for add/replace </td>
<td> The year the qualification was awarded, supplied as a valid FHIR `date`. The year component must be no later than the current year and no more than 90 years earlier; a year-only value such as `2000` is accepted. </td></tr>

<tr><td> educational-qualification.institution </td>
<td> Mandatory for add/replace </td>
<td> The institution or education provider that awarded the qualification (maximum 255 characters). </td></tr>

<tr><td> educational-qualification.city </td>
<td> Mandatory for add/replace </td>
<td> The city where the institution is located (maximum 100 characters). </td></tr>

<tr><td> educational-qualification.country </td>
<td> Mandatory for add/replace </td>
<td> The country in which the institution is located, using a valid ISO 3166-1 alpha-2 country code. </td></tr>
</table>

* Behaviour:
  * The `cpn` must identify a live HPI practitioner record
  * The `version-id` must match the current Practitioner record version
  * The caller must be an authorised RA user; NR users are forbidden from using this operation
  * The `ra-identifier` must match the authenticated RA context; `replace` and `remove` may only target qualifications sourced from that RA
  * All items are validated before persistence. Any invalid item rejects the entire request without applying other valid items
  * Repeated identifiers in the same request are rejected
  * An `add` matching an existing qualification across all qualification fields (case-insensitive comparison after trimming whitespace) is ignored rather than duplicated. This duplicate handling does not make `replace` or `remove` requests idempotent
  * Only the qualifications included in the request are changed; all other educational qualifications remain as they are

* Update-educational-qualification example request:

```json
{
  "resourceType": "Parameters",
  "parameter": [
    {
      "name": "cpn",
      "valueString": "28AQGN"
    },
    {
      "name": "version-id",
      "valueString": "32718"
    },
    {
      "name": "ra-identifier",
      "valueString": "353542"
    },
    {
      "name": "educational-qualification",
      "part": [
        { "name": "action", "valueCode": "add" },
        { "name": "fullname", "valueString": "Bachelor of Science" },
        { "name": "shortname", "valueString": "BSc" },
        { "name": "year", "valueDate": "2000" },
        { "name": "institution", "valueString": "University of Otago" },
        { "name": "city", "valueString": "Dunedin" },
        { "name": "country", "valueCode": "NZ" }
      ]
    },
    {
      "name": "educational-qualification",
      "part": [
        { "name": "action", "valueCode": "replace" },
        { "name": "id", "valueString": "edu-12345" },
        { "name": "fullname", "valueString": "Bachelor of Science (Honours)" },
        { "name": "shortname", "valueString": "BSc(Hons)" },
        { "name": "year", "valueDate": "2001" },
        { "name": "institution", "valueString": "University of Otago" },
        { "name": "city", "valueString": "Dunedin" },
        { "name": "country", "valueCode": "NZ" }
      ]
    },
    {
      "name": "educational-qualification",
      "part": [
        { "name": "action", "valueCode": "remove" },
        { "name": "id", "valueString": "edu-67890" }
      ]
    }
  ]
}
```

#### Update-educational-qualification Rules and errors

[For Request rules and errors click here](/general.html#request-rules-and-errors)

* **Update-educational-qualification rules**
  * A practitioner update request must include a valid `cpn` and the current `version-id`
  * The caller must be an authorised RA user; NR users are forbidden from using this operation
  * The supplied `ra-identifier` is required and must match the authenticated RA context
  * Each `educational-qualification` item must include an `action` value of `add`, `replace`, or `remove`
  * `add` and `replace` requests must include `fullname`, `shortname`, `year`, `institution`, `city`, and `country`; whitespace-only values are invalid
  * `replace` and `remove` requests must include the existing educational qualification `id`, and that qualification must be sourced from the caller’s RA
  * Repeated non-empty qualification identifiers in one request are rejected
  * Text limits are 255 characters for `fullname` and `institution`, 20 for `shortname`, and 100 for `city`
  * The year in `year` must be no later than the current year and no more than 90 years earlier
  * A country code must be a valid ISO 3166-1 alpha-2 value and must pass HPI validation before persistence
  * A duplicate `add` matching all fields of an existing qualification is ignored; repeated `replace` and `remove` requests are not idempotent
  * Only the qualifications mentioned in the request are changed; all other educational qualifications continue unchanged

* _Update-educational-qualification errors_
  * _`cpn` is required and must identify a live practitioner record_
  * _`version-id` is required and must match the current record version_
  * _The caller is not authorised to update this practitioner record_
  * _The supplied RA identifier does not match the caller’s authenticated RA context_
  * _`educational-qualification.action` is required and must be one of `add`, `replace`, or `remove`_
  * _`educational-qualification.id` is required for `replace` and `remove`, and must identify an item sourced from the caller’s RA_
  * _The educational qualification payload is incomplete or contains invalid values_
  * _The supplied country code is not valid_
  * _A field exceeds its maximum permitted length_
  * _The qualification year is in the future or more than 90 years old_
  * _The request contains repeated qualification identifiers_
  * _The entire request was rejected because one or more items failed validation; no changes were persisted_

---

* **Update-educational-qualification response behaviour**
  * On successful update the HPI returns the updated Practitioner resource with the new educational qualification data and incremented version identifier
  * The operation is subject to optimistic locking and will reject stale updates with a version conflict response

* _Update-educational-qualification response errors_
  * _Version conflict: the supplied version-id is stale_
  * _Forbidden: the caller does not have the required practitioner update authority_
  * _Unprocessable Entity (422): required educational qualification parameters are missing or malformed_

This operation supports the requirement to maintain a practitioner’s educational qualification history while allowing an authorised RA to add, replace, or remove entries without disturbing unrelated qualification data.

### Update-registration

* Allows an authorised Responsible Authority (RA) user to update a practitioner’s registration details, including the annual practising certificate (APC), registration status, scope of practice, additional authorisations, and practice conditions.
* This operation is invoked as a FHIR Parameters resource using an HTTP POST request to the HPI endpoint, for example: `POST <Endpoint>/Practitioner/$update-registration`

#### Overview

A practitioner’s registration is updated by sending the live CPN, the current record version, and the registration payload to be replaced or adjusted. The request is validated before the HPI updates the practitioner record, and the returned resource includes the updated registration state and the new version identifier.

#### Update-registration processing steps

1. The user selects a practitioner whose registration is to be updated in the integrating application
2. The integrating application sends an HTTP POST request to the HPI using the `$update-registration` operation
3. The request payload is validated for mandatory identifiers, valid dates and periods, and a valid RA context
4. The HPI checks that the CPN exists, the `version-id` matches the current practitioner version, and the caller’s RA matches the practitioner source
5. The registration details are merged and validated using the current HPI registration rules
6. The updated practitioner record is persisted and the new record version is returned to the caller
7. The integrating application displays the updated registration details and retains the new version identifier for subsequent updates

<h3>In Parameters</h3>
<table>
<style>
table, th, td {
  border: 1px solid black;
  border-collapse: collapse;
}
</style>
<tr><th> Parameter name </th>
<th> Mandatory / Optional </th>
<th> Description </th></tr>

<tr><td> cpn </td>
<td> Mandatory </td>
<td> The live HPI person identifier (CPN) of the practitioner being updated. </td></tr>

<tr><td> version-id </td>
<td> Mandatory </td>
<td> The current Practitioner record version number. This is used for optimistic concurrency checks. </td></tr>

<tr><td> ra-identifier </td>
<td> Mandatory for RA updates </td>
<td> The responsible authority identifier for the caller, used to ensure the caller can only update registrations for their own practitioners. </td></tr>

<tr><td> registration-initial-date </td>
<td> Optional </td>
<td> The date the practitioner was originally registered. If omitted during an update, the current value is retained where available. </td></tr>

<tr><td> registration-status-code </td>
<td> Mandatory </td>
<td> A FHIR `part` containing a status code and corresponding period. This represents the current registration status and when it applies. </td></tr>

<tr><td> period </td>
<td> Mandatory </td>
<td> The APC validity period for the practitioner. It must include both start and end dates. </td></tr>

<tr><td> scope-of-practice </td>
<td> Mandatory </td>
<td> One or more `part` values containing a code and period describing the scope of practice for the practitioner. </td></tr>

<tr><td> additional-authorisation </td>
<td> Optional </td>
<td> One or more `part` values containing an authorisation code and period. </td></tr>

<tr><td> condition-on-practice </td>
<td> Optional </td>
<td> One or more `part` values containing a description and period for any practice condition or restriction. </td></tr>
</table>

* Behaviour:
  * The `cpn` must resolve to an existing live practitioner record
  * The `version-id` must match the current practitioner version
  * The caller must be an authorised RA user and must match the practitioner’s RA context
  * Registration collection data is treated as replace-with-history, not hard delete
  * If a collection item is omitted from an update, it is end-dated or made inactive rather than permanently deleted

* Update-registration example request:

```json
{
  "resourceType": "Parameters",
  "parameter": [
    {
      "name": "cpn",
      "valueString": "28AQGN"
    },
    {
      "name": "version-id",
      "valueString": "32718"
    },
    {
      "name": "ra-identifier",
      "valueString": "353542"
    },
    {
      "name": "registration-initial-date",
      "valueDate": "2022-11-22"
    },
    {
      "name": "registration-status-code",
      "part": [
        {
          "name": "code",
          "valueCode": "current"
        },
        {
          "name": "period",
          "valuePeriod": {
            "start": "2022-11-22"
          }
        }
      ]
    },
    {
      "name": "period",
      "valuePeriod": {
        "start": "2026-04-01",
        "end": "2027-03-31"
      }
    },
    {
      "name": "scope-of-practice",
      "part": [
        {
          "name": "code",
          "valueCode": "CHIR"
        },
        {
          "name": "period",
          "valuePeriod": {
            "start": "2022-11-22"
          }
        }
      ]
    },
    {
      "name": "additional-authorisation",
      "part": [
        {
          "name": "code",
          "valueCode": "IMMU"
        },
        {
          "name": "period",
          "valuePeriod": {
            "start": "2022-11-22"
          }
        }
      ]
    },
    {
      "name": "condition-on-practice",
      "part": [
        {
          "name": "description",
          "valueString": "Supervision required for first 6 months"
        },
        {
          "name": "period",
          "valuePeriod": {
            "start": "2022-11-22"
          }
        }
      ]
    }
  ]
}
```

#### Update-registration Rules and errors

[For Request rules and errors click here](/general.html#request-rules-and-errors)

* **Update-registration rules**
  * A practitioner update-registration request must include a valid `cpn` and the current `version-id`
  * The caller must be an authorised RA user with permission to update practitioner details
  * The supplied `ra-identifier` must match the current practitioner source context
  * `registration-status-code` is mandatory and must include a valid code and period
  * `period` is mandatory and must represent the APC validity window with `start` and `end`
  * `scope-of-practice` is mandatory and must include at least one code/period pair
  * All period values must be valid and must have `start <= end`
  * If `registration-initial-date` is omitted on an update, the existing date must be retained if already present
  * Collection-based registration values such as scope, authorisation, and conditions use replace-with-history semantics
  * Omitted previous collection items are not deleted; they are marked inactive or end-dated rather than hard removed
  * Status and code values must be valid values from the relevant HISO and NZHTS code sets

* _Update-registration errors_
  * _`cpn` is required and must identify a live practitioner record_
  * _`version-id` is required and must match the current record version_
  * _The caller is not permitted to update this practitioner record_
  * _The supplied RA identifier does not match the practitioner’s source authority_
  * _Registration status code and period are required_
  * _APC period must include a valid start and end date_
  * _Scope of practice entries are required and must contain valid code and period values_
  * _One or more period values are invalid or end before start_
  * _The practitioner registration payload failed validation and was not persisted_

---

* **Update-registration date and period rules**
  * A registration period or status period must be formatted as a valid FHIR period and must not end before it starts
  * `registration-initial-date` may be supplied as a past date, today, or a future date to support pre-registration scenarios
  * The HPI preserves the existing initial registration date when a new update omits it

* _Update-registration date and period errors_
  * _Period start cannot be after period end_
  * _Registration status period is required_
  * _A supplied date is not valid for the registration update request_

---

* **Update-registration collection semantics**
  * `scope-of-practice`, `additional-authorisation`, and `condition-on-practice` are updated as collections
  * Items supplied in the request replace or add active values for the current registration state
  * Items not supplied in the request are treated as inactive or end-dated to preserve history and support auditability

* _Update-registration collection errors_
  * _The registration payload contains invalid collection items or invalid coding values_
  * _Validation of the merged registration state failed before persistence_

---

* **Update-registration response behaviour**
  * On successful update the HPI returns the updated Practitioner resource with the new registration data and incremented version identifier
  * The operation is subject to optimistic locking and will reject stale updates with a version conflict response

* _Update-registration response errors_
  * _Version conflict: the supplied version-id is stale_
  * _Forbidden: the caller does not have the required practitioner update authority_
  * _Bad request: required registration parameters are missing or malformed_

This operation supports the maintainers’ requirement to update core registration details without removing the historical record, while still providing the current active registration data and version-aware concurrency controls.
