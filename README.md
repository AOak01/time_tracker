# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

Brief -
Timesheet Tracker - Let users log hours against projects or clients. Show totals by day, week, and project.


Thank you for watching my demo.

This was a real learning curve for me, as I have only worked with Rails for the "Hello World" task. I've mainly focussed on Python and JavaScript and TypeScript. So learning a language on the fly while working on this project was interesting! Luckily there are plenty of resources out there to help.

Having focussed entirely on frontend development on my last 2 projects, going full stack again was a little daunting, my last full stack project was the final team project from my Makers course. Which used JavaScript and Python (front and back respectively) communicating using JSON. So working in one language though unfamiliar made the process more straight forward.

Although TDD is a way to write more robust software, given the 2 week time scale and my unfamiliarity with Ruby and my rustiness with fullstack engineering I decided to forego testing, given more time I would either have learned how to write tests in Ruby and gone down a more traditional TDD route, or added tests after for a more solid project.

Luckily once I'd figured out the routing and CRUD operations for one database, it was almost a copy and paste (with fiddling paramaters) excecise for the remaining database.

Nice to have/going forward!

There are quite a few "Nice to haves" I have with this project.

Having spend most of my time working on the backend and syntax debugging, I had little time to focus on my frontend. As it stands the page is functional not fashionable! I would like to add some CSS (probably using Tailwind as I'm familiar with the framework as my last 2 projects have been using it).

Although the brief did state users, I decided early on to focus on getting the core functionality of the Time Tracker working and then if I had time to add User Log in with password salting and hashing.
The brief does state logging hours against a project or company, currently hours can only be logged against a project, but are displayed as a summary of hours against a company too. I would add further functionality for this feature.

I would also tidy up the project details page, by having a selectable by Week option which expands into the daily hours for that given week.

I would also add  a calender drop down for date selection, as there are different ways people write dates, currently the format is DD/MM/YYYY. A calender function would get rid of any ambiguity making the user experience easier. There is placeholder tet for this field, but I think a selectable date would be a better option for the future.

More CSS to make the pages prettier!

I would also add part of hours being added. This was a feature I overlooked, and have just been adding full hours during testing. I would allow it to accept increments 0.25 of an hour (15 minutes). 

Blockers:

I had so many blockers with this one! While I am familiar with JavaScript/TypeScript and Python I have never worked with Ruby before - the initial tech test I did was done in RoR but didn't use Ruby. So having to learn how to read and write Ruby was the first one. Luckily there are some great docs with lots of examples to help.

I started out using different names for my CRUD methods. This caused errors early on until after research (Thank you to one particular article on Stack-Overflow, unfortunately lost in the morass of opened tabs I have in my browser) I found that RoR convention uses specific method names pre-built into the framework, having corrected the more bespoke method names to these got rid of a couple of headaches.