%%%%%%%%%%%%%%%%%%%%%%
% Your code goes here:
%%%%%%%%%%%%%%%%%%%%%%

% basically we need to find shortest path so lets use bfs
% state keeps track of: current room, path taken, keys we got, and all possible keys
search(Actions):-
    initial(Start),
    findall(KeyColor,key(_,KeyColor),AllKeys),
    bfs([[state(Start,[],[],AllKeys)]],Actions).

% bfs queue - each element is a list with current state and visited stuff
% if we hit the treasure room, just reverse the path and we're done
bfs([[state(Room,Path,_,_)|_]|_],Actions):-
    treasure(Room),
    reverse(Path,Actions).

% otherwise keep exploring - get all possible next moves from current room
bfs([[state(Room,Path,Keys,AllKeys)|_]|Rest],Actions):-
    findall([state(NextRoom,[Action|Path],NewKeys,AllKeys)],
            (next_move(Room,Keys,NextRoom,Action,AllKeys),
             update_keys(NextRoom,Keys,AllKeys,NewKeys)),
            NewStates),
    append(Rest,NewStates,Queue),
    bfs(Queue,Actions).

% figure out where we can move from current room
next_move(Room,Keys,NextRoom,move(Room,NextRoom),_AllKeys):-
    can_move(Room,NextRoom,Keys).

% doors work both ways so check both directions
can_move(Room1,Room2,_Keys):-
    door(Room1,Room2).

can_move(Room1, Room2, _Keys):-
    door(Room2,Room1).

% for locked doors, we need the right key
can_move(Room1,Room2,Keys):-
    locked_door(Room1,Room2,KeyColor),
    member(KeyColor,Keys).

can_move(Room1, Room2, Keys):-
    locked_door(Room2, Room1, KeyColor),
    member(KeyColor, Keys).

% pick up key if the room has one and we dont have it yet
update_keys(Room,Keys,AllKeys,NewKeys):-
    key(Room,KeyColor),
    member(KeyColor,AllKeys),
    \+ member(KeyColor,Keys),
    !,
    NewKeys=[KeyColor|Keys].

% no key in this room so keys stay the same
update_keys(_,Keys,_,Keys).
