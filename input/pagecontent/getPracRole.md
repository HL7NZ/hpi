

### Read PractitionerRole with Identifier (hpi-practitionerrole-id)

<div>
{% include get-practitionerrole.svg %}
</div>

Read PractitionerRole processing steps:

1. The user supplies an hpi-practitionerrole-id for the PractitionerRole to be looked up.
2. The integrating application sends an HTTP GET request for the PractitionerRole resource using the hpi-practitionerrole-id to identify the PractitionerRole whose information is being requested E.g. GET\<Endpoint>/PractitionerRole/R00000009-H.
3. The request is validated - ALT: Validation failure. OperationOutcome resource returned
4. The PractitionerRole resource is retrieved from the HPI - ALT: For this read-by-ID request, if the PractitionerRole does not exist, a not-found response is returned (with an OperationOutcome).
5. The response containing the PractitionerRole resource is returned

For PractitionerRole searches using the `practitioner`, `identifier`, or other supported search parameters, see [Search PractitionerRole](/searchPracRole.html).

[For more information on read vs query click here](/general.html#read-resource-by-id)


### Get PractitionerRole Rules and errors

[For Request rules and errors click here](/general.html#request-rules-and-errors)

* **Get PractitionerRole rules**
  * A PractitionerRole read request must include a valid hpi-practitionerrole-id

* _Get PractitionerRole errors_
  * _“Invalid id: ” (HTTP 404 Not found, Error, Processing)_
