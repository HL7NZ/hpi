

### Search PractitionerRole by Practitioner (hpi-person-id)

<div>
{% include query-practitionerrole.svg %}
</div>

**Search PractitionerRole by Practitioner (hpi-person-id) Processing steps**

1. The user initiates searching a PractitionerRole in the integrating application.
2. The integrating application sends an HTTP GET request (a FHIR search) for the list of PractitionerRole resources that reference the Practitioner resource for the supplied hpi-person-id E.g. GET\<Endpoint>/PractitionerRole?practitioner=99ZZZZ
3. The request is validated - ALT: Validation failure. OperationOutcome resource returned
4. The PractitionerRole resources related to the supplied hpi-person-id are retrieved from the HPI - ALT: No matching PractitionerRole resources found. An empty searchset Bundle is returned (with `total` equal to `0`).
5. The response containing a searchset Bundle of PractitionerRole resources is returned. A search that finds no matching resources still returns a Bundle, not an OperationOutcome.
6. The consuming application displays the matching Practitioner Role details to the user

### Search parameters and pagination

For this search by PractitionerRole attributes, `practitioner` is required. The `organization`, `location`, and `role` parameters are optional filters and may be used with `practitioner`.

The search supports `_count` and `_offset`:

* If `_count` is omitted, the page size defaults to `10`. Values must be between `1` and `50`.
* If `_offset` is omitted, it defaults to `0`. Values must be `0` or greater.

### Using _ include parameter
When specified by _ include, the Practitioner, Organization and Location records are included in the response <br />
__Note:__ This requires read permission on the included resource <br />
E.g. GET\<Endpoint>/PractitionerRole?practitioner=99ZZZS&_include=PractitionerRole:practitioner

[For more information on search PractitionerRole click here](/capabilityStatement.html#practitionerrole)
  

### Search PractitionerRole by identifier (hpi-practitionerrole-id)

A PractitionerRole can also be searched for using its HPI PractitionerRole identifier:

```http
GET [base]/PractitionerRole?identifier=R00000009-H&_include=PractitionerRole:practitioner
```

The identifier system is optional. If supplied, it must be the HPI PractitionerRole identifier system:
`https://standards.digital.health.nz/ns/hpi-practitionerrole-id`.

Only one identifier value may be supplied. At least one `_include` is required; the supported include paths are:

* `PractitionerRole:practitioner`
* `PractitionerRole:organization`
* `PractitionerRole:location`

`_revinclude` is not supported for this search. If no PractitionerRole matches the identifier, the response is an empty FHIR searchset Bundle with `total` equal to `0`.


### Search PractitionerRole Rules and errors

[For Request rules and errors click here](/general.html#request-rules-and-errors)

* **Search PractitionerRole rules**
  * A search by PractitionerRole attributes must include a valid hpi-person-id as the `practitioner` parameter. This requirement does not apply to the identifier search above.
  * A PractitionerRole search may include: 
    * hpi-facility-id
    * hpi-organisation-id
    * role
    * active status

* _Search PractitionerRole errors_
  * _"Practitioner required" (HTTP 422 Unknown, Error, Processing)_
