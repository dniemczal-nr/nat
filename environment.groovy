[
		// DO NOT ALTER THE FOLLOWING SECTION IF YOU ARE USING THE SHARED ENGINEERING DATABASE. Please use one set of database schemas.
		// Schemas that do not have a username associated with them may be dropped without notice.
		database: [
				url: 'jdbc:oracle:thin:@pncpreview.db.sna.fs.caws.local:1521:PNC',
				// provider - specify 'aws' if using AWS, otherwise remove the property
				provider: 'aws',
				// admin - credentials for the admin (AWS) or system user (non-AWS database instances).
				admin: [
						username: 'pnc_admin_user',
						encryptedPassword: '8f14b41fb56315d7d54f0dd3bf725c2bccde1a50fcae0ebc53207c03d359fdef2b1e37f87b06ae10'
				],
				common:[
						// database schema names are constructed using the following properties
						// e.g. <purpose>_<retention>_<owner>_<SO/FU>_<schemaName>_<freeText> - DEV_1_JBloggs_SO_AZS1_FREE.
						// Note - the length of the name when constructed cannot exceed 30 characters.
						name: [
								//    purpose: '', // Optional (if specified must be populated), defaults to 'DEV'
								//    retention: , // Optional (if specified must be populated), defaults to 1. Must be numeric. Only used for cleanup purposes on engineering instances.
								owner: 'tpw', // Optional (if specified must be populated), defaults to current system username.
								freeText: '' // Optional, defaults to empty.
						],
						// used for schema passwords unless overridden in this file
						encryptedPassword: '8f14b41fb56315d7d54f0dd3bf725c2bccde1a50fcae0ebc53207c03d359fdef2b1e37f87b06ae10',
						creationOptions:[
								// onExists - 'replace' drops and re-creates the schemas if they already exist
								// 'skip' - assumes empty schemas already exist (useful if the empty NetReveal schemas have been created manually),
								// 'fail' - process fails if the schemas already exist.
								onExists:'replace'
						],
						tablespace: [
								// Path to store Tablespace files on the database server.
								// Mandatory if you intend to run tablespace creation process on a non-RDS instance.
								// Note - The path must exist there on the database server.
								directory: '.' // Defaults to database servers working directory, ignored for AWS databases
						]
				]
		],
		

		external: [
				externalIp: '10.222.55.4'
		],

		network: [
				// portMask - If you are using a shared development server, it is possible to specify a network mask,
				// so that the ports used by the various solution  components can be given distinct values per deployment.
				portMask : '98'
		],
		builderExecutionEnv: [
				// optional Distributed Builder execution environment settings
				numExecutors  : '1', // not used in 'local' mode
				numCores      : '4',
				sparkMaster   : 'local[*,4]', // Spark 'local', 'yarn' and standalone ('spark://[host]:[port]') modes supported				
				executorMemory: '4G', // not used when running in 'local' mode
				driverMemory  : '4G', // amount of memory used by the Spark driver process
				otherSparkArgs: ''
		],
]

