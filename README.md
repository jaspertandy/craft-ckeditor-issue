Run `docker compose up mysql`

Restore the database in `craft-errors.sql`

Stop containers. Run `docker compose up`

Log in to admin:

Username: hello@example.com
Password: Hello123456

Navigate to Graphiql

Run the query:

```
query {
  entries(section: ":notempty:") {
    id
    __typename

    ... on testentrytype_Entry {
      content {
        ... on matrixentrytype_Entry {
          content { html }
        }
      }
    }
  }
}
```

Observe error:

```
{
  "errors": [
    {
      "debugMessage": "Method craft\\elements\\ElementCollection::getParsedContent does not exist.",
      "message": "Internal server error",
      "extensions": {
        "category": "internal"
      },
      "trace": [
        {
          "file": "/app/vendor/craftcms/ckeditor/src/gql/CkeditorData.php",
          "line": 29,
          "call": "Illuminate\\Support\\Collection::__call()"
        },
        {
          "file": "/app/vendor/craftcms/cms/src/gql/base/ObjectType.php",
          "line": 47,
          "call": "craft\\ckeditor\\gql\\CkeditorData::resolve()"
        },
```

etc...
