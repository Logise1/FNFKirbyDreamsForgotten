function onNoteCreation(event) {
    if (event.noteType != "Miss") return;
}

function onDadHit(event) {
    if (event.noteType != "Miss") return;
    event.cancel();
}
