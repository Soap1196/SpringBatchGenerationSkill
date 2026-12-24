# Spring Batch Project Spec

Fill in this file to describe the project you want. Claude reads it and generates the code.

**How to fill it in**

- Replace each `<required>` with your value.
- Replace each `<optional: ...>`, or leave it as is to accept the default it names.
- Each folder section has numbered file blocks. Copy a block to add another file, and delete blocks you don't need.
- If you don't need a folder at all, set its **Include** line to `no`.
- Use the exact class names from one section when you refer to them in another. If you left a class name blank, refer to its file block instead, such as `Reader file 1`.

---

## 1. Project

| Setting | Value |
|---|---|
| Project name (artifactId) | `<optional: from the repository name>` |
| Group ID | `<required>` |
| Base package | `<optional: group ID + repository name>` |
| Description | `<optional: none>` |
| Spring Boot 4.x version | `<optional: latest stable 4.x>` |
| Output directory | `<optional: current directory>` |

Fixed stack: Maven, JDK 21, Spring Boot 4.x, Spring Framework 7.x, Spring Batch 6.x, IBM Db2 over JDBC.

### Naming conventions

Use the repository name as a guide for naming every file and folder. Take it from the Git remote, or from the root folder name if there is no remote. A name you enter in this file always takes priority.

For a repository named `customer-import`:

| Item | Convention | Example |
|---|---|---|
| Project name (artifactId) | Lowercase with hyphens | `customer-import` |
| Base package folder | Lowercase, no hyphens or underscores | `customerimport` |
| Java classes and their files | Subject from the repository name, then the role | `CustomerImportJobConfig`, `CustomerImportReader` |
| Test classes | Class name, then `Test` | `CustomerImportReaderTest` |
| Resource and sample files | Lowercase with hyphens | `customer-import-sample.csv` |

The role folders (`config`, `model`, `reader` and so on) keep their names. When a folder has several files, add what sets each one apart, such as `CustomerImportCsvReader` and `CustomerImportDatabaseReader`. Files with fixed names, such as `pom.xml` and `application.yml`, don't change.

### Database and metadata

Db2 is the only database, and all database access uses JDBC. Job metadata is also stored in Db2, so failed jobs can be restarted.

| Setting | Value |
|---|---|
| Db2 platform (LUW, z/OS or IBM i) | `<optional: LUW>` |
| Schema for application tables | `<optional: the user's default schema>` |
| Batch metadata table prefix (include the schema if needed) | `<optional: BATCH_>` |
| Connection URL (`jdbc:db2://host:port/database`) | `<optional: read from the environment variable DB_URL>` |
| Create the batch metadata tables on startup (`always` or `never`) | `<optional: never>` |

With `never`, create the tables before the first run using Spring Batch's Db2 script, `org/springframework/batch/core/schema-db2.sql`.

Don't put passwords in this file. The generated project reads credentials from environment variables.

### Folder layout

Folders are created under `src/main/java/<base package>/`. Change a path here to rename or move one.

| Folder | Path | Purpose |
|---|---|---|
| Config | `<optional: config>` | Defines jobs and steps and connects the other pieces |
| Model | `<optional: model>` | Data classes passed between reader, processor and writer |
| Reader | `<optional: reader>` | Gets items from a source |
| Processor | `<optional: processor>` | Validates, filters or transforms each item |
| Writer | `<optional: writer>` | Saves items to a destination |
| Tasklet | `<optional: tasklet>` | Single-action steps that don't process items |
| Runner | `<optional: runner>` | Starts jobs |

---

## 2. Config folder

**Purpose:** Holds the `@Configuration` classes that define each job, its steps and the order they run in. It also holds shared beans, such as an extra data source or a task executor. Business logic belongs in the other folders.

**Include:** yes

### Config file 1

- **Class name:** `<optional: from the repository name, e.g. ImportCustomersJobConfig>`
- **Purpose:** `<required>`
- **Job name:** `<required for a job config, e.g. importCustomersJob>`
- **Job parameters (name, type, required?):** `<optional: none>`
- **Other beans to define:** `<optional: none>`

**Steps, in the order they run.** A `chunk` step uses a reader, an optional processor and a writer. A `tasklet` step uses only a tasklet.

| Order | Step name | Type | Reader | Processor | Writer | Tasklet | Chunk size |
|---|---|---|---|---|---|---|---|
| 1 | `<required>` | `<chunk or tasklet>` | `<class or ->` | `<class or ->` | `<class or ->` | `<class or ->` | `<optional: 100>` |
| 2 | | | | | | | |

- **Conditional flow:** `<optional: run in order and stop on failure>`
- **Retry (step, exceptions, number of retries after the first attempt):** `<optional: none>`
- **Skip (step, exceptions, maximum skipped items):** `<optional: none>`

### Config file 2

- **Class name:** `<optional: from the repository name>`
- **Purpose:** `<required>`
- **Job name:** `<required for a job config>`
- **Job parameters (name, type, required?):** `<optional: none>`
- **Other beans to define:** `<optional: none>`
- **Steps:** `<copy the steps table and the lines below it from Config file 1>`

---

## 3. Model folder

**Purpose:** Holds the data classes that move through a step: what the reader returns and what the writer receives. Use separate input and output models when the processor changes the shape of the data.

**Include:** yes

### Model file 1

- **Class name:** `<optional: from the repository name, e.g. CustomerInput>`
- **Purpose:** `<required>`
- **Kind (`record` or `class`):** `<optional: record>`

| Field | Java type | Source column or property | Rules (required, max length, format, ID) |
|---|---|---|---|
| `<required>` | `<required>` | `<optional: same as field>` | `<optional: none>` |
| | | | |

### Model file 2

- **Class name:** `<optional: from the repository name, e.g. CustomerOutput>`
- **Purpose:** `<required>`
- **Kind (`record` or `class`):** `<optional: record>`

| Field | Java type | Source column or property | Rules (required, max length, format, ID) |
|---|---|---|---|
| `<required>` | `<required>` | `<optional: same as field>` | `<optional: none>` |
| | | | |

---

## 4. Reader folder

**Purpose:** Holds the components that get data from a source, such as a file, database, API or queue. A reader returns one item at a time, and `null` when there is no more data. It shouldn't change the data beyond mapping it to a model.

**Include:** yes

### Reader file 1

- **Class name:** `<optional: from the repository name, e.g. CustomerFileReader>`
- **Purpose:** `<required>`
- **Source type (CSV, fixed-width, JSON, XML, Db2 via JDBC, REST API, Kafka, custom):** `<required>`
- **Source location (file path, query, URL or topic):** `<required>`
- **Returns (model class):** `<required>`
- **Format details (delimiter, header lines, encoding, sort key, page size):** `<optional: standard for the source type>`
- **Job parameters used:** `<optional: none>`

### Reader file 2

- **Class name:** `<optional: from the repository name>`
- **Purpose:** `<required>`
- **Source type:** `<required>`
- **Source location:** `<required>`
- **Returns (model class):** `<required>`
- **Format details:** `<optional: standard for the source type>`
- **Job parameters used:** `<optional: none>`

---

## 5. Processor folder

**Purpose:** Holds the business logic applied to each item between reading and writing: validation, filtering, enrichment and conversion. Returning `null` filters the item out, so it never reaches the writer. Skip this folder if items are written exactly as they are read.

**Include:** yes

### Processor file 1

- **Class name:** `<optional: from the repository name, e.g. CustomerProcessor>`
- **Purpose:** `<required>`
- **Input model:** `<required>`
- **Output model:** `<required>`
- **Transformation rules:** `<required, e.g. trim names, uppercase the country code>`
- **Filter out items when:** `<optional: never>`
- **Invalid items (`filter`, `throw` to fail or skip):** `<optional: throw>`
- **Services or lookups needed:** `<optional: none>`

### Processor file 2

- **Class name:** `<optional: from the repository name>`
- **Purpose:** `<required>`
- **Input model:** `<required>`
- **Output model:** `<required>`
- **Transformation rules:** `<required>`
- **Filter out items when:** `<optional: never>`
- **Invalid items:** `<optional: throw>`
- **Services or lookups needed:** `<optional: none>`

---

## 6. Writer folder

**Purpose:** Holds the components that save data to a destination, such as a database, file, API or queue. A writer receives a whole chunk of items at once, so it can write in batches.

**Include:** yes

### Writer file 1

- **Class name:** `<optional: from the repository name, e.g. CustomerDatabaseWriter>`
- **Purpose:** `<required>`
- **Destination type (Db2 via JDBC, CSV, JSON, XML, REST API, Kafka, custom):** `<required>`
- **Destination location (table, file path, URL or topic):** `<required>`
- **Accepts (model class):** `<required>`
- **Write mode (`insert`, `update`, `upsert`, `append` or `overwrite`):** `<optional: insert for databases, overwrite for files>`
- **Key fields for update or upsert:** `<optional: none>`
- **Format details (delimiter, header, column order):** `<optional: standard for the destination type>`

### Writer file 2

- **Class name:** `<optional: from the repository name>`
- **Purpose:** `<required>`
- **Destination type:** `<required>`
- **Destination location:** `<required>`
- **Accepts (model class):** `<required>`
- **Write mode:** `<optional: insert for databases, overwrite for files>`
- **Key fields for update or upsert:** `<optional: none>`
- **Format details:** `<optional: standard for the destination type>`

---

## 7. Tasklet folder

**Purpose:** Holds steps that perform one action instead of processing items one by one, such as deleting old files, archiving input, running a stored procedure or sending a notification.

**Include:** yes

### Tasklet file 1

- **Class name:** `<optional: from the repository name, e.g. ArchiveInputFileTasklet>`
- **Purpose:** `<required>`
- **What it does, step by step:** `<required>`
- **Inputs (job parameters, properties):** `<optional: none>`
- **On failure (`fail the job` or `log and continue`):** `<optional: fail the job>`

### Tasklet file 2

- **Class name:** `<optional: from the repository name>`
- **Purpose:** `<required>`
- **What it does, step by step:** `<required>`
- **Inputs:** `<optional: none>`
- **On failure:** `<optional: fail the job>`

---

## 8. Runner folder

**Purpose:** Holds the classes that start jobs: at application startup, on a schedule or from a request. A runner builds the job parameters, launches the job and reports the result. Set **Include** to `no` if you have one job and Spring Boot's built-in startup launch is enough.

**Include:** yes

### Runner file 1

- **Class name:** `<optional: from the repository name, e.g. ImportCustomersJobRunner>`
- **Purpose:** `<required>`
- **Job to start (job name):** `<required>`
- **Trigger (`startup`, `schedule` or `REST endpoint`):** `<optional: startup>`
- **Schedule (cron and time zone) or endpoint path:** `<required for schedule or REST endpoint>`
- **Job parameters and where each value comes from:** `<optional: none>`
- **Can the job run again with the same parameters?** `<optional: yes, by adding a unique run parameter>`
- **Exit with an error code if the job fails (startup only):** `<optional: yes>`

### Runner file 2

- **Class name:** `<optional: from the repository name>`
- **Purpose:** `<required>`
- **Job to start (job name):** `<required>`
- **Trigger:** `<optional: startup>`
- **Schedule or endpoint path:** `<required for schedule or REST endpoint>`
- **Job parameters and where each value comes from:** `<optional: none>`
- **Can the job run again with the same parameters?** `<optional: yes, by adding a unique run parameter>`
- **Exit with an error code if the job fails (startup only):** `<optional: yes>`

---

## 9. Resources folder

**Purpose:** Holds the files the application reads at run time, under `src/main/resources/`: the YAML configuration and the FreeMarker templates.

### Configuration file (`application.yml`)

**Purpose:** Holds the settings that can change without changing code, such as the database connection, batch settings, file locations and chunk sizes. It's always generated, using the values from the rest of this file. Spring Boot loads it automatically.

- **Extra properties (name, default value, purpose):** `<optional: none>`
- **Profiles (name and what differs, such as `dev` or `prod`):** `<optional: none>`

### Templates folder

**Purpose:** Holds FreeMarker (`.ftl`) templates, which control the layout of generated text such as reports, output files or email bodies. The Java code supplies the data.

**Include:** yes

**Folder name (under `src/main/resources/`):** `<optional: templates>`

#### Template file 1

- **File name:** `<optional: from the repository name, e.g. customer-import-report.ftl>`
- **Purpose:** `<required>`
- **Used by (writer, processor or tasklet class):** `<required>`
- **Output format (text, CSV, XML, JSON or HTML):** `<required>`
- **Data passed to the template:** `<required, e.g. a list of CustomerOutput and the run date>`
- **Layout or sample output:** `<required>`

#### Template file 2

- **File name:** `<optional: from the repository name>`
- **Purpose:** `<required>`
- **Used by:** `<required>`
- **Output format:** `<required>`
- **Data passed to the template:** `<required>`
- **Layout or sample output:** `<required>`

---

## 10. Anything else

- **Tests to generate:** `<optional: a test class for each generated class that needs one, except config classes>`
- **Classes to leave untested:** `<optional: none>`
- **Extra test cases or sample data:** `<optional: none>`
- **Other requirements (logging, listeners, Docker, code style):** `<optional: none>`

---

## Instructions for Claude

These rules apply when generating a project from a completed copy of this file.

### Before generating

1. If a `<required>` value is missing in an included block, ask for all missing values in one message. Ignore file blocks the user left entirely unfilled.
2. Apply the stated default for each `<optional: ...>` left in place, and list the defaults used when you finish.
3. Check that every class named in a steps table is defined in its own section, and that the reader, processor and writer types in each step match. Ask about any mismatch.
4. Treat example values (`e.g. ...`) as examples, never as answers.

### Spring Batch 6 and Spring Boot 4 rules

Many published examples target Spring Batch 5 and are out of date. Follow these instead:

- **Dependencies:** use `spring-boot-starter-batch-jdbc`, plus the Db2 driver `com.ibm.db2:jcc` (runtime scope, version managed by Spring Boot). For tests, use `spring-boot-starter-batch-jdbc-test`.
- **Database access:** use JDBC only, with `JdbcCursorItemReader`, `JdbcPagingItemReader`, `JdbcBatchItemWriter` or `JdbcClient`. Don't add JPA, Hibernate or Spring Data.
- **Db2 SQL:** write SQL for the chosen platform. Use `MERGE` for upserts and a unique sort key for paging readers.
- **Auto-configuration:** don't add `@EnableBatchProcessing` or extend `DefaultBatchConfiguration`, because Spring Boot's batch auto-configuration then backs off.
- **Metadata tables:** set `spring.batch.jdbc.initialize-schema` and `spring.batch.jdbc.table-prefix` from the project settings. Don't use `embedded`, which never creates tables on Db2.
- **Chunk steps:** use `new StepBuilder(name, jobRepository).<I, O>chunk(size).transactionManager(txManager)`. `chunk(size, txManager)` is deprecated for removal.
- **Retry:** `retryLimit(n)` counts retries after the first attempt, so `retryLimit(2)` allows three attempts. Retries run inside the same transaction; for errors that make the transaction unusable, use skip instead.
- **Launching:** inject `JobOperator` and call `start(job, jobParameters)`. `JobLauncher` is deprecated.
- **Runners:** when the project has a custom runner, set `spring.batch.job.enabled=false`. Otherwise, Spring Boot also launches the job at startup.
- **Readers and writers:** pass required dependencies through builders or constructors. Use `@StepScope` when a bean needs job parameters, and make sure stateful readers and writers are registered as streams so restart works.
- **Configuration file:** generate `src/main/resources/application.yml`, not `application.properties`. Put profile settings in `application-<profile>.yml`. Read credentials from environment variables, such as `${DB_USERNAME}` and `${DB_PASSWORD}`, and never write real passwords.
- **FreeMarker:** when templates are included, add `spring-boot-starter-freemarker` and inject the auto-configured `freemarker.template.Configuration`. Spring Boot looks for templates in `classpath:/templates/`; if the folder name differs, set `spring.freemarker.template-loader-path`. Escape values to suit XML, HTML and JSON output.
- **Packages:** several were moved in version 6:

| Types | Package |
|---|---|
| `Job`, `JobExecution` | `org.springframework.batch.core.job` |
| `JobParameters`, `JobParametersBuilder`, `RunIdIncrementer` | `org.springframework.batch.core.job.parameters` |
| `Step`, `StepContribution`, `StepExecution` | `org.springframework.batch.core.step` |
| `JobExecutionListener`, `StepExecutionListener`, other listeners | `org.springframework.batch.core.listener` |
| `ItemReader`, `ItemProcessor`, `ItemWriter`, `Chunk` | `org.springframework.batch.infrastructure.item` |
| `RepeatStatus` | `org.springframework.batch.infrastructure.repeat` |

### After generating

Build the project and run its tests with Maven (`mvn verify`) on JDK 21. Report the actual result, including any failures.

### Generating tests

Generate tests alongside the code for every included folder except config. Don't write tests for config classes, and don't add full job tests unless the user asks for them under "Tests to generate". Any choice the user made in section 10 overrides these rules.

**General rules**

- Put each test in `src/test/java`, in the same package as the class it covers, and name it `<ClassName>Test`. Put sample files in `src/test/resources`.
- Use JUnit, AssertJ and Mockito, which come with the test starter. Call the class directly where possible, and start a Spring context only when the behavior depends on it.
- Take test cases from the spec: every transformation rule, filter condition, field rule and failure setting should have at least one test.
- Check results, not just that the code ran. Don't test getters, record accessors or Spring Batch itself.
- Tests must run offline and without credentials. Mock external services, and use `@TempDir` for files the test writes.
- For database classes, use an in-memory H2 database in Db2 mode (`MODE=DB2`, test scope), and set `spring.batch.jdbc.initialize-schema=always` in the test properties. If the SQL only works on real Db2, tell the user and suggest the Testcontainers Db2 module, which needs Docker.

**What to test in each folder**

| Folder | Generate a test when | Cover |
|---|---|---|
| Model | The class has validation, defaults, calculated values or custom methods. Skip plain data classes. | Valid values, each rule being broken, boundary values |
| Reader | Always | Fields mapped correctly, all items returned in order, `null` at the end, empty source, malformed record, missing source |
| Processor | Always | Each transformation rule, each filter condition returning `null`, invalid items handled as specified, lookup service failures |
| Writer | Always | Every item in a chunk written with correct values, the chosen write mode (including an existing key for update or upsert), empty chunk, destination failure passed on as an exception |
| Tasklet | Always | The action's result, `RepeatStatus.FINISHED` returned, nothing to do (such as a missing file), failure handled as specified |
| Runner | Always | The right job started with the right parameters, a unique parameter on each run if reruns are allowed, behavior when the job fails |

**How to test Spring Batch classes**

- **Readers and file writers:** if the class is an `ItemStream`, call `open(new ExecutionContext())` before using it and `close()` afterward. For file writers, close before checking the file's contents.
- **Restart:** for readers that save their position, read some items, call `update(executionContext)`, then open a new reader with that context and check that it continues from the next item.
- **Writers:** pass items with `Chunk.of(...)`.
- **Tasklets:** create a `StepExecution` with `MetaDataInstanceFactory.createStepExecution(jobParameters)`, then pass `new StepContribution(stepExecution)` and `new ChunkContext(new StepContext(stepExecution))` to `execute`.
- **`@StepScope` beans:** construct the class directly and pass the job parameter values as arguments. Use `StepScopeTestUtils` only when the late binding itself needs testing.
- **Runners:** mock `JobOperator`, capture the `JobParameters` passed to `start`, and check them. For scheduled runners, call the method directly instead of waiting for the schedule. For REST runners, use `MockMvc` and check the response status.
- **Templates:** render each template with sample data and compare the whole output. Include empty data, missing optional values and characters that need escaping.

`MetaDataInstanceFactory` and `StepScopeTestUtils` are in `org.springframework.batch.test`.

When you finish, list any class you left without a test and why.
