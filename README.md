# Gemavatar (Redmine 6.0 - 7.0)

## Disclaimer
This project is a fork of the excellent https://bitbucket.org/celebdor/gemavatar
Since there have been no updates since a while, I decided to update it to make it Redmine 3+ compatible.\
I forked surick1's repository and did some refactoring to make it compatible with Redmine 6+.
- removed some old code parts
- removed the dependency on RMagick
- modernized the DB model, the plugin needs to be reinstalled, **no direct upgrade possible**
- put the JS to a separate file
- verified to work with Redmine 6.1.7 and **7.0.4** (Rails 8.1, Propshaft) without code changes
- fixed the plugin tests (removed the `Engines` dependency, fixtures match the DB schema)

## About
``Gemavatar`` is a ``Redmine`` plugin for replacing the gravatars (they must 
be enabled) with the jpeg pictures stored in the ldap auth_source that 
``Redmine`` is configured to work with.

Compatibility
-------------

| Redmine | Status |
|---------|--------|
| 6.0.x, 6.1.x | works (tested with 6.1.7) |
| 7.0.x | works (tested with 7.0.4) |

Requires Redmine 6.0.0 or higher (`requires_redmine`), the `net-ldap` gem
shipped with Redmine, and an LDAP auth source configured in Redmine.

Installation
------------

Git clone the repo in the plugins folder
`git clone https://github.com/pentekl/redmine_gemavatar.git`

Please be sure that the folder is named `redmine_gemavatar`

Do the migration on the database (will create the table with the pictures):

`ruby bin/rake redmine:plugins RAILS_ENV="production"`

Restart the web server service.

Configuration
-------------

Go to Administration -> Plugins and click ``Configure`` on the Gemavatar
plugin.

There you must set:

- The maximum time the avatars are cached on disk.
- Whether to allow users to refetch their own avatar from AD.
- The string that defines the property in your LDAP server where the photo is stored (`thumbnailphoto` works for me, but `jpegphoto` was the original plugin value)

Running the tests
-----------------

From the Redmine root directory (a test database must be configured):

`bin/rails test plugins/redmine_gemavatar/test/unit/picture_test.rb`

Checking that it works
----------------------

* Just go to your user page, and your avatar should be visible there.
* ~~Note that the jpeg pictures are **automatically cropped to be squared**~~
