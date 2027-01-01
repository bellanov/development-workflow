Complete `neovim` tutorial and graduate from IDEs forever.

### 1.1 Moving the Cursor

- `k` — Move up
- `j` — Move down
- `h` — Move left
- `l` — Move right

### 1.2 Exiting Neovim

- `:q!`, then `Enter` — Quit without saving

### 1.3 Text Editing: Deletion

- `x` — Delete the character under the cursor

### 1.4 Text Editing: Insertion

- `i` — Insert text before the cursor

### 1.5 Text Editing: Appending

- `A` — Append text at the end of the line

### 1.6 Editing a File

- `nvim <file_name>` — Open a file for editing
- `:wq` — Save changes and quit

### 2.1 Deletion Commands

- `dw` — Delete a word
- `2dw` — Delete the next two words

### 2.2 More Deletion Commands

- `d$` — Delete until the end of the line

### 2.3 Operators and Motions

Many commands that change text combine an **operator** and a **motion**, such as `d{motion}`.

- `d` — Deletion operator
- `{motion}` — Specifies the text the operator acts on

**Common motions:**

- `w` — To the start of the next word, excluding its first character
- `e` — To the end of the current word, including its last character
- `$` — To the end of the line, including its last character

### 2.4 Using a Count for a Motion

Typing a number before a motion repeats it that many times.

- `2w` — Move the cursor two words forward
- `3e` — Move the cursor to the end of the third word forward
- `0` — Move to the start of the line

### 2.5 Using a Count to Delete More

Typing a number with an operator repeats it that many times.

- `d2w` — Delete two words forward

### 2.6 Operating on Lines

- `dd` — Delete the whole line
- `2dd` — Delete two lines

### 2.7 The Undo Command

- `u` — Undo the last change
- `U` — Undo the latest changes made on one line

### 3.1 The Put Command

- `p` — Put previously deleted or copied text after the cursor
- `P` — Put previously deleted or copied text before the cursor

### 3.2 The Replace Command

- `rx` — Replace the character under the cursor with `x`

### 3.3 The Change Operator

- `ce` — Delete through the end of the word and enter insert mode

### 3.4 More Changes Using `c`

The change operator uses the same motions as delete.

- `c$` — Change all text until the end of the line

### 4.1 Cursor Location and File Status

- `Ctrl+g` — Show your location in the file and the file status
- `G` — Move to the bottom of the file
- `gg` — Move to the start of the file
- `483G` — Move to line 483

### 4.2 The Search Command

- `/` — Search forwards for a phrase
- `?` — Search backwards for a phrase
- `Enter` — Find the first occurrence
- `n` — Search for the same phrase again
- `N` — Search for the same phrase in the opposite directionion
