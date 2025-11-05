Feature: Validatingplace API's 
@AddPlace @Regression
Scenario: Verify if Place is being succesfully added using AddPlace API
	Given Add place Payload with "<name>" "<language>" "<address>"
	When user calls "AddPlaceAPI" with "post" http request
	Then the API call got success with status code 200
	And "status" in response body is "OK"
	And "scope" in response body is "APP"
	And verify place_Id created maps to "<name>" using "getPlaceAPI"
	
Examples:
	|name		|language		|address			|
	|AAHouse	|English		|World Cross Center	|
#	|BBHouse	|Spanish		|Sea Cross Center	|

@DeletePlace @Regression
Scenario: Verify id Delete place functionality is working
	Given Delete place Payload
	When user calls "DeletePlaceAPI" with "post" http request
	Then the API call got success with status code 200
	And "status" in response body is "OK"

	
	
