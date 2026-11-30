# What we've learnt

This is our playground notebook, not a technical manual. Keep it short, friendly and easy to understand. No programming knowledge needed.

We can try things, break things, change our minds and have fun. When we eventually start a real game, this notebook will help us decide what to keep and what to do differently.

## 30 November 2026 — Our first dungeon

### 1. We can build a dungeon we can see and edit

**What we tried:** Making a little dungeon in Godot.

**What we learnt:** Our first version made the dungeon from code, which made editing awkward. The second version showed the rooms, walls, door and shrine in Godot's editor.

**For the real game:** We want to build and change rooms visually, rather than write code for each room.

### 2. The building blocks are not the whole game

**What we tried:** Using LevelBlock to make dungeon walls and floors.

**What we learnt:** We could see a basic textured dungeon in the editor. LevelBlock gives us a way to build the space. It doesn't give us a complete game.

**Still to try:** Check the plug-in works properly, then play with doors, secret walls, traps and enemies. Seeing the dungeon in the editor doesn't prove everything works when we play.

### 3. One door is a start, not a finished door system

**What we found:** Our test has a door and a shrine, but its code expects those two particular objects.

**What we learnt:** We need to try putting several doors and other objects into a room without writing separate code for every one.

**Still to try:** Two doors that open and close independently, and a switch that opens a secret passage.

### 4. A trap could be like a box of LEGO

**Our idea:** Choose what sets the trap off, then choose what happens. A pressure plate could cause a curse. A chest could use that same curse.

**Still to try:** Make two different objects use the same effect. See whether setting them up is easy.

This is an idea, not a feature we've proved yet.

### 5. We want to play, not spend all our time planning

**What we decided:** This project is a test bed. We don't need a finished game, perfect code, a story or deadlines.

**For the real game:** When we've learnt enough, we'll archive this project and start fresh if we want to. We can take the good ideas and any useful code with us.

## Experiment 001 — Different ways through walls (ready to try)

**What we're trying:** A little corridor with nine rooms. Some have doors, others have secret walls, and some walls let us walk through with the right item.

**What we want to learn:** Can we use the same rules for different-looking passages? Can we make a wall look solid but let someone through? Is opening a door different from unlocking it?

**Still to try:** Play all nine rooms in Godot. We haven't proved these behaviours yet. Random mazes will be a separate experiment.

## How to add a learning

Add a short dated entry whenever we discover something useful. Use ordinary words, and only a few sentences:

- **What we tried:** The little experiment.
- **What we learnt:** What actually happened, good or bad.
- **For the real game / Still to try:** What we might keep, change or test next.

An idea that hasn't been tested must say so. We can be wrong and update our understanding later. Keep detailed code notes, technical decisions and formal requirements in their own documents; this is the easy-to-read version.
