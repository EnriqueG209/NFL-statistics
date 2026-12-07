# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "NFL Statistics Tracker"            # the name at the top of every page
TAGLINE = "Explore NFL players, teams, and season statistics."
ICON = "trophy"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Enrique Granados"
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = ""                              # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "player"
ITEMS = "players"

BROWSE_TITLE = "All items"
BROWSE_INTRO = "Every item, in order. Click one to see its details."

DETAIL_RELATED_TITLE = "Season Statistics"
DETAIL_RELATED_EMPTY = "Nothing related to this one yet."

SEARCH_HINT = "Search by name"

REPORT_TITLE = "2025 Team Statistics Report"
REPORT_INTRO = "Compare simulated offensive statistics for recorded players by current team."

ADD_TITLE = "Add an item"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
ADD_FORM = [
    {"name": "first_name", "label": "First Name",
     "type": "text", "required": True},

    {"name": "last_name", "label": "Last Name",
     "type": "text", "required": True},

    {"name": "position", "label": "Position",
     "type": "text", "required": True},

    {"name": "jersey_number", "label": "Jersey Number",
     "type": "number", "required": True},

    {"name": "birth_date", "label": "Birth Date",
     "type": "date", "required": True},

    {"name": "team_id", "label": "Team",
     "type": "select",
     "options": "queries/add_options.sql",
     "required": True},
]
