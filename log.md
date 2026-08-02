# 2026-08-02
... Apparently I still had myself marked with my other account while uploading. ^^; Fixed!

# 2026-08-02
Finally completed the certification project! =D

# 2026-08-02
... It helps if you add columns to the rest of the table with foreign keys that will allow for joining tables together. ^^;;

Now that that is done, I can do this:
SELECT * FROM catalogue_objects RIGHT JOIN planet ON catalogue_objects.obj_id=planet.obj_id;

---

# 2026-08-01 (update) & 2026-08-02
Went through what catalogues I could find to get designations for the various astronomical objects I have used in this project. I have designed a couple more tables -- one for the catalogues and star maps that I used, and another to list the astronomical objects by their catalogue and designations. This way, the database can be searched by catalogue and designation. I think I might leave it at this. This seems to work and isn't as messy as my original junction table idea.

It will just be a matter of implementing these tables in the proper project version of the database, now.

---

# 2026-08-01
I think I have an idea of how to build the junction table according to the project instructions. I realised that I could make a table of astronomical objects and whether they are catalogued, and if so, which catalogue or atlas or other publication they are in. For galaxies, you have the NGC, IC, and Messier catalogues. For stars, the Gliese catalogue, and star atlases, such as Norton's 2000.0, and the Cambridge Star Atlas. Planets and moons, I'm not so sure of, though some ancient texts might be of help here. Failing that, a boolean column that indicates whether objects are catalogued might not be the worst idea. 

For galaxies and stars, there might be some overlap in catalogues or atlas entries?

I'll see how it goes.

---

# 2026-07-31 & 2026-08-01
Set up VSCodium (an open-source version of VS Code) for working on the actual certification project. Created and filled out the database with its various tables and data. I don't think Code Road likes VSCodium -- the test runner isn't working: 'test runner failed'.

The entire reason I had decided to try VSCodium was because the Github Codespaces which run a browser-based version of VS Code didn't much like my browser (Vivaldi), having the same issue with the test runner not working. 

I have exported and downloaded a copy of the database I am working on, at least. I can rebuild the database if I have to.

For now, though, it is... 02:11 in the morning, and Artizo Dev Containers for VSCodium has decided it also doesn't want to work after using the command palette to get the container rebuilt in case it's just some weird quirk of something not loading in correctly.

I think I am going to give up for tonight and come back to this later.

---

# 2026-07-30
Typed up the rest of the column data, made extra columns for foreign keys to link moons to planets, planets to stars, stars to galaxies. I also added a junction table, as the project requires 5 tables. I will admit I'm not certain if it's implemented correctly, but it at least works, which for now is enough.

Practice version complete, I suppose?

---

# 2026-07-29
Completed research for the 'moon' table, and also added a couple extra galaxies to my notes for the 'galaxy' table. Typed up the 'star' table.

---

# 2026-07-28 & 2026-07-29
Rejigged the planet and star tables after checking the certification project's specification again. Space distances are difficult: because the distance from the Earth to the Sun is, on the cosmic scale, tiny, the unit of measurement we use for this -- AU, or Astronomical Units -- ends up producing ridiculously large numbers when applied to distances outside the solar system. In turn, trying to apply parsecs or lightyears to distances within the solar system just turns into a farce of ridiculously tiny numbers that require exponent markers.

For this reason, I decided to just use TEXT as the data type on 'distance_from_the_earth' on the 'star' table. I can more easily mark in an exponent for the lightyear distance between Earth and the Sun, and once the distances get into the millions of lightyears, I can also mark that more efficiently if I'm using TEXT.

---

# 2026-07-27
Started on a practice version of the 'universe' database for freeCodeCamp's Relational Database certification project #1, using the notes I took during the evening. I still have to fill out the 'stars' table. I'm hoping this will help me to kind of figure out how I'm going to go about building this thing.

---
