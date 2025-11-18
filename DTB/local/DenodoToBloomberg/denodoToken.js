/*GATEWAY SCRIPT*/

/*
  Licensed Materials - Property of IBM
  IBM WebSphere DataPower Appliances
  Copyright IBM Corporation 2014,2016. All Rights Reserved.
  US Government Users Restricted Rights - Use, duplication or disclosure
  restricted by GSA ADP Schedule Contract with IBM Corp.
*/

var urlopen = require ('urlopen');

// create a context named `myContext` if not exist
var ctx = session.name('myContext') || session.createContext('myContext');
var userName = ctx.getVar('username');
var password = ctx.getVar('password');
var grantType = ctx.getVar('granttype');
var scope = "";
var AuthURL = ctx.getVar('AuthURL');
var sslProfile = ctx.getVar('SSLProfile');

// define urlopen user agent options
var ua_options = {
    'persistentConnection': true,
    'allowCompression': false,
    'followRedirect': true,
    'maxRedirects': 8,
    'http10Only': false,
    'rewriteHost': false
};
var httpUA = new urlopen.HttpUserAgent(ua_options);

// get and set user agent options via .get() and .set()
var setting = httpUA.get();
httpUA.set('rewriteHost', true);

//Assign payload to body

var data = "grant_type="+grantType+"&"+"scope="+scope+"&"+"client_id="+userName+"&"+"client_secret="+password;

        var sslProfile = 'Denodo';
var buffer = new Buffer(userName+":"+password);
var auth = buffer.toString('base64');


// define the urlopen options


  var headers = {
  'Content-Type': 'application/x-www-form-urlencoded'};
  
  
  

var options = {
    target: AuthURL,
    sslClientProfile: sslProfile,
    method: 'post',
	headers: headers,
    timeout: 60,
    data: data,
    agent: httpUA,
};

// open connection to target and send data over
urlopen.open (options, function (error, response) {
    if (error) {
        // an error occurred during request sending or response header parsing
		        var responseStatusCode = response.statusCode;
		ctx.setVar('ResponseCode', responseStatusCode);
        session.output.write ("urlopen connect error: " + JSON.stringify(error));
    } else {
        // read response data
        // get the response status code
        var responseStatusCode = response.statusCode;
		ctx.setVar('ResponseCode', responseStatusCode);
        if (responseStatusCode == 200) {
            response.readAsBuffer(function(error, responseData) {
                if (error) {
                    // error while reading response or transferring data to Buffer
					        var responseStatusCode = response.statusCode;
		ctx.setVar('ResponseCode', responseStatusCode);
                    session.output.write("readAsBuffer error: " + JSON.stringify(error));
                } else {
					        var responseStatusCode = response.statusCode;
		ctx.setVar('ResponseCode', responseStatusCode);
                    session.output.write(responseData);
                }
				var myBuf = responseData.toString('ascii')
					// set/get/delete variable on the named context
ctx.setVar('DecodedJSON', myBuf);


            });
        } else {
			        var responseStatusCode = response.statusCode;
		ctx.setVar('ResponseCode', responseStatusCode);
            session.output.write ("urlopen target return statusCode " + responseStatusCode);
        }
    }
}); // end of urlopen.open()