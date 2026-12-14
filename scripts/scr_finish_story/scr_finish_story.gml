function finish_story(_title, _text)
{
    global.ending_title = _title;
    global.ending_text = _text;

    room_goto(rm_ending);
}