
## Mailstats

This is some shell scripts that work together to parse log data
from Sendmail servers and create a graph showing how and how many
messages were handled each day.  Message totals are shown as either
accepted, rejected, or placed in quarantine, in a stacked-bar graph.
Additional information is included on the graph to show how many
connections to the SMTP server were rejected because of "slamming"
(trying to force messages through without first waiting for the SMTP
greeting), and how many were turned away for grey-listing.

The scripts were originally developped for an environment that had
multiple SMTP servers, handling thousands of messages per day.
The installation that they currently reside in (and thus that
the scripts found here are configured for) has a single SMTP server
handling approximately 100 messages per day.  Review the main script
(mailstats.graph), and adjust the y-axis maximum hard-limit as is
suitable for your own environment.

## Documentation

No documentation has been prepared for this.  It's really a couple
of very simple scripts, intended to read mail server log data and
produce a graph showing how (and how many) messages have been handled
over time.  No special privileges, beyond permission to read archived
mail server logs, are required.

Note, though that these scripts use predictable file names in /tmp.
This is a deliberate choice, made for human convenience.  Basic steps
are taken to mitigate the chances that invocation of these scripts
could be subject to race conditions resulting in any system corruption,
but it is expected that the script will run with minimal privileges.

## Support

There is no support, I'm afraid.  This is about as simple as a couple
of shell scripts can be and still accomplish something remotely useful.
Requirements are simple:

   - a Bourne-compatible shell, such as Bash
   - An Awk interpreter
   - GnuPlot (works for sure with gnuplot-4.x or newer; probably will
     work with even older versions)
   - mail log data collected by a Sendmail MTA; No attempt has been
     made to adjust these scripts to work with logs gathered by other
     SMTP software.
   - (optional) passwordless-ssh access to the SMTP server in your
     environment, if the mail server logs are not stored on the system
     running these scripts.

## License

BSD Zero Clause License

## Changelog

2.0  - update the awk command for cleaner logic;
     - limit output to past 8 years' worth of collected data;
     - programmatically determine y-axis maximum, with a configured hard-limit;

## TODO

- run-time configuration for how far back in time the graph should go.
- there are most certainly some assumptions made about where data
  files reside and how they're collected.  Please take these scripts
  more as inspiration for local development rather than as a complete
  data analysis solution.
