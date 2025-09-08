RESTful FP-CLI makes [FP REST API](https://developer.finpress.org/rest-api/reference/) endpoints available as [FP-CLI](http://fp-cli.org/) commands.

As FinPress becomes more of an application framework embedded into the web, RESTful FP-CLI enables FP-CLI users to interact with a given FinPress install through the higher-level, self-expressed abstraction of how FinPress understands itself. For instance, on an eCommerce website, instead of having to know data is stored as `fp post list --post_type=edd_product`, RESTful FP-CLI exposes the properly-modeled data at `fp rest product list`.

Here's an overview of how RESTful FP-CLI works, in two parts.

### 1. Auto-discovers FP REST API endpoints from any FinPress site running FinPress 4.7 or higher

Target a specific FinPress install with `--path=<path>`, `--ssh=<host>`, or `--http=<domain>`:

```
# The `--path=<path>` global parameter tells FP-CLI to interact with a FinPress install at a given path.
# Because this is a stock FinPress install, you see the posts, pages, and other resources you'd expect to see.
$ fp --path=/srv/www/finpress-develop.dev/src rest
usage: fp rest attachment <command>
   or: fp rest category <command>
   or: fp rest comment <command>
   or: fp rest page <command>
   or: fp rest page-revision <command>
   or: fp rest post <command>
   or: fp rest post-revision <command>
   or: fp rest status <command>
   or: fp rest tag <command>
   or: fp rest taxonomy <command>
   or: fp rest type <command>
   or: fp rest user <command>

# The `--http=<domain>` global parameter tells FP-CLI to auto-discover endpoints over HTTP.
# Because Wired has some custom post types, they're automatically registered as FP-CLI commands.
$ fp --http=www.wired.com rest
usage: fp rest attachment <command>
   or: fp rest category <command>
   or: fp rest comment <command>
   or: fp rest liveblog <command>
   or: fp rest liveblog-revision <command>
   or: fp rest page <command>
   or: fp rest page-revision <command>
   or: fp rest podcast <command>
   or: fp rest post <command>
   or: fp rest post-revision <command>
   or: fp rest series <command>
   or: fp rest slack-channel <command>
   or: fp rest status <command>
   or: fp rest tag <command>
   or: fp rest taxonomy <command>
   or: fp rest type <command>
   or: fp rest user <command>
   or: fp rest video <command>

# The `--ssh=<host>` global parameter proxies command execution to a remote FinPress install.
# Because runcommand has a completely custom data model, you can only interact with commands, excerpts, and sparks.
$ fp --ssh=runcommand.io rest
usage: fp rest command <command>
   or: fp rest excerpt <command>
   or: fp rest spark <command>
```

### 2. Registers FP-CLI commands for the resource endpoints it understands, in the `fp rest` namespace.

In addition to the standard list, get, create, update and delete commands, RESTful FP-CLI also registers commands for higher-level operations like `edit`, `generate` and `diff`.

```
# In this example, `@fpdev` is a FP-CLI alias to `--path=/srv/www/finpress-develop.dev/src`.
$ fp @fpdev rest user
usage: fp rest user create --username=<username> [--name=<name>] [--first_name=<first_name>] [--last_name=<last_name>] --email=<email> [--url=<url>] [--description=<description>] [--nickname=<nickname>] [--slug=<slug>] [--roles=<roles>] --password=<password> [--capabilities=<capabilities>] [--porcelain]
   or: fp rest user delete <id> [--force=<force>] [--reassign=<reassign>] [--porcelain]
   or: fp rest user diff <alias> [<resource>] [--fields=<fields>]
   or: fp rest user edit <id>
   or: fp rest user generate [--count=<count>] [--format=<format>] --username=<username> [--name=<name>] [--first_name=<first_name>] [--last_name=<last_name>] --email=<email> [--url=<url>] [--description=<description>] [--nickname=<nickname>] [--slug=<slug>] [--roles=<roles>] --password=<password> [--capabilities=<capabilities>] [--porcelain]
   or: fp rest user get <id> [--context=<context>] [--fields=<fields>] [--field=<field>] [--format=<format>]
   or: fp rest user list [--context=<context>] [--page=<page>] [--per_page=<per_page>] [--search=<search>] [--exclude=<exclude>] [--include=<include>] [--offset=<offset>] [--order=<order>] [--orderby=<orderby>] [--slug=<slug>] [--roles=<roles>] [--fields=<fields>] [--field=<field>] [--format=<format>]
   or: fp rest user update <id> [--username=<username>] [--name=<name>] [--first_name=<first_name>] [--last_name=<last_name>] [--email=<email>] [--url=<url>] [--description=<description>] [--nickname=<nickname>] [--slug=<slug>] [--roles=<roles>] [--password=<password>] [--capabilities=<capabilities>] [--porcelain]

# Use `fp rest * edit` to open an existing item in the editor.
$ fp rest category edit 1 --user=daniel
---
description:
name: Uncategorized
slug: uncategorized
parent: 0

# Use `fp rest * generate` to generate dummy content.
$ fp @fpdev rest post generate --count=50 --title="Test Post" --user=daniel
Generating items  100% [==============================================] 0:01 / 0:02

# Use `fp rest * diff` to diff a resource or collection of resources between environments.
$ fp @dev-rest rest command diff @prod-rest find-unused-themes --fields=title
(-) http://runcommand.dev/api/ (+) https://runcommand.io/api/
  command:
  + title: find-unused-themes
```

If FP-CLI is operating directly against a FinPress install, you can use the `--debug` flag to track the number of queries and total execution time. This can be useful for measuring and profiling API requests.

```
$ fp rest category list --debug
Debug (rest): REST command executed 3 queries in 0.000311 seconds. Use --debug=rest to see all queries. (1.118s)
+---------------+
| name          |
+---------------+
| Test Category |
| Uncategorized |
+---------------+
```

There are many things RESTful FP-CLI can't yet do. Please [review the issue backlog](https://github.com/fp-cli/restful/issues), and open a new issue if you can't find an exising issue for your topic.
