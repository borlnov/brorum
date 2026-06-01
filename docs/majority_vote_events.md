<!--
SPDX-FileCopyrightText: 2026 Benoit Rolandeau <borlnov.obsessio@gmail.com>

SPDX-License-Identifier: Apache-2.0
-->

# Majority vote events <!-- omit from toc -->

## Table of Contents

- [Table of Contents](#table-of-contents)
- [Presentation](#presentation)
- [Options](#options)
- [Events](#events)
  - [Vote creation](#vote-creation)
  - [Vote info](#vote-info)
  - [Update vote](#update-vote)
  - [Submit vote](#submit-vote)
  - [Submit update vote](#submit-update-vote)
  - [Vote result](#vote-result)

## Presentation

In majority vote sessions, all the users can vote for options of the session. The option with the
most votes wins.

## Options

When an user creates a majority vote session, they can specify this following options:

- `allowAbstain`:
  - If true, users can choose to abstain from voting
  - If false, users must choose
  one of the options to vote.
  - _Default value: true_
- `abstainMayWin`:
  - If true, the abstain option can win if it has the most votes. In this case, the result of the
    vote is considered as "no decision".
    - If the abstain option is tied with one or more options, then the `tieStrategy` is applied
  - If false, the abstain option cannot win. If it has the most votes, the second most voted option
    wins.
    - If there is a tie to guess the second most voted option, then the `tieStrategy` is applied.
  - _Default value: false_
- `allowMultipleVotes`:
  - If true, users can vote for multiple options.
  - If false, users can only vote for one option.
  - _Default value: false_
- `multipleVotesMaxNb`:
  - If `allowMultipleVotes` is true, this option specifies the maximum number of options a user can
    vote for. If null, there is no limit.
  - If `allowMultipleVotes` is false, this option is ignored.
  - _Default value: 1_
- `allowVoteChange`:
  - If true, users can change their vote until the end of the session.
  - If false, users cannot change their vote after they have voted once.
  - _Default value: false_
- `tieStrategy`:
  - This option specifies the strategy to use in case of a tie between two or more options. The
    possible values are:
    - `random`: the winner is randomly chosen among the tied options.
    - `all`: all the tied options are considered as winners.
    - `revote`: a new vote is organised with only the tied options until there is a single winner.
      In this case, the `maxTimeToVote` is reset for the new vote. If the `maxTimeToVote` option is
      null, there is no limit for the new vote.
    - `none`: no option is considered as a winner in case of a tie.
  - _Default value: none_
- `anonymousVotes`:
  - If true, the votes are anonymous and users cannot see who voted for which option.
  - If false, the votes are not anonymous and users can see who voted for which option.
  - _Default value: true_
- `showVotesWhenVoting`:
  - If true, the voter can see who voted for which option during the session.
  - If false, the voter cannot see who voted for which option during the session.
  - Note: if `anonymousVotes` is true, the voter can only see the number of votes for each option
    and not who voted for which option
  - _Default value: false_
- `showVotesAfterSessionEnd`:
  - If true, users can see who voted for which option after the end of the session.
  - If false, users cannot see who voted for which option after the end of the session. They can
    only see the winning option(s) and the number of votes for each option.
  - Note: if `anonymousVotes` is true, this option has no effect.
  - _Default value: false_
- `maxTimeToVote`:
  - This option specifies the maximum time to vote for the session. If null, there is no limit.
  - If the session end time is reached and there are still users who haven't voted, those users are
    considered as abstaining from voting.
  - _Default value: null_
- `minParticipantsRequired`:
  - This option specifies the minimum number of participants required for the vote to start.
  - If the number of participants in the session is less than this value, the vote cannot be started
    by the organisers.
    If this option is null, there is no minimum number of participants required to start the vote.
  - _Default value: null_
- `voteChoices`:
  - This option is used to define the possible choices to vote for.
  - This is an array of objects with the following properties:
    - `choiceId`: the id of the choice to vote for. This is a string that can be chosen by the user
      when creating the vote session.
    - `choiceName`: the name of the choice to vote for. This is a string that can be chosen by the
      user when creating the vote session.
    - `choiceDescription`: the description of the choice to vote for. This is a string that can be
      written by the user when creating the vote session (this is optional).
  - The `voteChoices` are displayed to the users in the same order as they are defined in this array

## Events

### Vote creation

When a user creates a majority vote session, the client sends a `voteCreate` event, which contains
the following data:

```yaml
{
  "event": "voteCreate",
  "data": {
    "eventSeqId": "a sequential unique id generated by the client to identify the event",
    "circleUuid": "the uuid of the circle",
    "sessionUuid": "the uuid of the session",
    "voteTempUniqueKey": "This is a temporary unique key generated by the client to identify the
        vote before the server assigns it an id",
    "voteName": "the name of the vote",
    "voteDescription": "the description of the vote",
    "type": "majority",
    "options": [
        {
            "optionId": "allowAbstain",
            "value": true,
        },
        {
            "optionId": "abstainMayWin",
            "value": false,
        },
        {
            "optionId": "allowMultipleVotes",
            "value": false,
        },
        {
            "optionId": "multipleVotesMaxNb",
            "value": 1,
        },
        {
            "optionId": "allowVoteChange",
            "value": false,
        },
        {
            "optionId": "tieStrategy",
            "value": "none",
        },
        {
            "optionId": "anonymousVotes",
            "value": true,
        },
        {
            "optionId": "showVotesWhenVoting",
            "value": false,
        },
        {
            "optionId": "showVotesAfterSessionEnd",
            "value": false,
        },
        {
            "optionId": "maxTimeToVote",
            "value": null,
        },
        {
            "optionId": "minParticipantsRequired",
            "value": null,
        },
        {
            "optionId": "voteChoices",
            "value": [
                {
                    "choiceId": "uuid-generated-choice-id-1",
                    "choiceName": "Option 1",
                    "choiceDescription": "This is the first option to vote for",
                },
                {
                    "choiceId": "uuid-generated-choice-id-2",
                    "choiceName": "Option 2",
                    "choiceDescription": "This is the second option to vote for",
                },
                {
                    "choiceId": "uuid-generated-choice-id-3",
                    "choiceName": "Option 3",
                    "choiceDescription": "This is the third option to vote for",
                },
            ],
        }
    ]
  }
}
```

### Vote info

The `voteInfo` event sent by the server looks like:

```yaml
{
  "event": "voteInfo",
  "data": {
    "eventSeqId": "a sequential unique id generated by the server to identify the event",
    "circleUuid": "the uuid of the circle",
    "sessionUuid": "the uuid of the session",
    "voteId": "the id of the vote",
    "voteTempUniqueKey": "the temporary unique key generated by the client which created the
        vote, to identify the vote before the server assigns it an id",
    "voteName": "the name of the vote",
    "voteDescription": "the description of the vote",
    "type": "majority",
    "status": "enum: notStarted | inProgress | done | closed",
    "options": [
        {
            "optionId": "allowAbstain",
            "value": true,
        },
        {
            "optionId": "abstainMayWin",
            "value": false,
        },
        {
            "optionId": "allowMultipleVotes",
            "value": false,
        },
        {
            "optionId": "multipleVotesMaxNb",
            "value": 1,
        },
        {
            "optionId": "allowVoteChange",
            "value": false,
        },
        {
            "optionId": "tieStrategy",
            "value": "none",
        },
        {
            "optionId": "anonymousVotes",
            "value": true,
        },
        {
            "optionId": "showVotesWhenVoting",
            "value": false,
        },
        {
            "optionId": "showVotesAfterSessionEnd",
            "value": false,
        },
        {
            "optionId": "maxTimeToVote",
            "value": null,
        },
        {
            "optionId": "minParticipantsRequired",
            "value": null,
        },
        {
            "optionId": "voteChoices",
            "value": [
                {
                    "choiceId": "uuid-generated-choice-id-1",
                    "choiceName": "Option 1",
                    "choiceDescription": "This is the first option to vote for",
                },
                {
                    "choiceId": "uuid-generated-choice-id-2",
                    "choiceName": "Option 2",
                    "choiceDescription": "This is the second option to vote for",
                },
                {
                    "choiceId": "uuid-generated-choice-id-3",
                    "choiceName": "Option 3",
                    "choiceDescription": "This is the third option to vote for",
                },
            ],
        }
    ]
  }
}
```

### Update vote

When an organiser wants to update a majority vote session, the client sends a `voteUpdate` event:

```yaml
{
  "event": "voteUpdate",
  "data": {
    "eventSeqId": "a sequential unique id generated by the client to identify the event",
    "circleUuid": "the uuid of the circle",
    "sessionUuid": "the uuid of the session",
    "voteId": "the id of the vote to update",
    "voteName": "the name of the vote",
    "voteDescription": "the description of the vote",
    "type": "the type of the vote, which corresponds to the voting method used for the vote
      (for example: majority vote, etc.)",
    "status": "enum: notStarted | inProgress | done",
    "options": [
        {
            "optionId": "tieStrategy",
            "value": "none",
        },
        {
            "optionId": "showVotesAfterSessionEnd",
            "value": false,
        },
        {
            "optionId": "maxTimeToVote",
            "value": null,
        }
    ]
  }
}
```

When a vote is in progress, only the following options can be updated. The other options can
only be updated before the vote starts. If an organiser tries to update an option that cannot be
updated at the current stage of the vote, the server will send an `error` event and not update the
vote info.

Updateable options when the vote is in progress:

- `tieStrategy`
- `showVotesAfterSessionEnd`
- `maxTimeToVote`

If the `maxTimeToVote` option is updated while the vote is in progress, the server will extend the
session end time if the new `maxTimeToVote` value is greater than the remaining time to vote.
If the new `maxTimeToVote` value is less than the time that has already passed since the vote
started, the server will raise an error.

### Submit vote

When a user wants to submit their vote for a majority vote session, they send this message to the
server:

```yaml
{
  "event": "voteSubmit",
  "data": {
    "eventSeqId": "a sequential unique id generated by the client to identify the event",
    "circleUuid": "the uuid of the circle",
    "sessionUuid": "the uuid of the session",
    "voteId": "the id of the vote",
    "voteSubmitTempUniqueKey": "This is a temporary unique key generated by the client to identify
        the vote submit before the server assigns it an id",
    "values": [
        {
            "optionId": "voteChoices",
            "value": [
                {
                    "choiceId": "uuid-generated-choice-id-1",
                },
                {
                    "choiceId": "uuid-generated-choice-id-2",
                }
            ]
        }
    ]
  }
}
```

If only one vote is authorised and the user tries to submit a vote with multiple choices, the server
will send an `error` event and not register the vote.

The server may send a `voteSubmitInfo` event, which will look like this:

```yaml
{
  "event": "voteSubmitInfo",
  "data": {
    "eventSeqId": "a sequential unique id generated by the server to identify the event",
    "circleUuid": "the uuid of the circle",
    "sessionUuid": "the uuid of the session",
    "voteId": "the id of the vote",
    "voteSubmitId": "the id of the vote submit assigned by the server",
    "voteSubmitTempUniqueKey": "the temporary unique key generated by the client which submitted the
        vote, to identify the vote submit before the server assigns it an id",
    "memberUuid?": "the uuid of the member which submitted the vote (this field is optional and may be
        empty to keep the anonymity of the participants, depending on the session settings and on
        the voting method used for the vote)",
    "values": [
        {
            "optionId": "voteChoices",
            "value": [
                {
                    "choiceId": "uuid-generated-choice-id-1",
                },
                {
                    "choiceId": "uuid-generated-choice-id-2",
                }
            ]
        }
    ]
  }
}
```

If the `showVotesWhenVoting` option is true, the server will also send a `voteSubmitInfo` event to
all the users in the session when a user submits their vote, to update the vote counts. And if the
`anonymousVotes` option is false, the `voteSubmitInfo` event sent to the users in the session will
also include the `memberUuid` of the user which submitted the vote to show who voted for which option.

### Submit update vote

If the `allowVoteChange` option is true for the majority vote session, users can update their vote
after submitting it for the first time by sending a `voteSubmitUpdate` event:

```yaml
{
  "event": "voteSubmitUpdate",
  "data": {
    "eventSeqId": "a sequential unique id generated by the client to identify the event",
    "circleUuid": "the uuid of the circle",
    "sessionUuid": "the uuid of the session",
    "voteId": "the id of the vote",
    "voteSubmitId": "the id of the vote submit assigned by the server",
    "values": [
        {
            "optionId": "voteChoices",
            "value": [
                {
                    "choiceId": "uuid-generated-choice-id-1",
                }
            ]
        }
    ]
  }
}
```

When `showVotesWhenVoting` is true, the server also sends a `voteSubmitInfo` event to all users in
the session when a user updates their vote, to update the vote counts. The same visibility
conditions apply as for an initial vote submission.

### Vote result

When a majority vote session ends, the server sends a `voteResult` event, which contains the
following info:

In case where the tie strategy is `all`:

```yaml
{
  "event": "voteResult",
  "data": {
    "eventSeqId": "a sequential unique id generated by the server to identify the event",
    "circleUuid": "the uuid of the circle",
    "sessionUuid": "the uuid of the session",
    "voteId": "the id of the vote",
    "result": {
        "allChoices": [
            {
                "choiceId": "uuid-generated-choice-id-1",
                "voteCount": 2,
                "isWinning": true,
                "voters?": ["memberUuid1", "memberUuid2"]
            },
            {
                "choiceId": "uuid-generated-choice-id-2",
                "voteCount": 2,
                "isWinning": true,
                "voters?": ["memberUuid3", "memberUuid4"]
            },
            {
                "choiceId": "uuid-generated-choice-id-3",
                "voteCount": 1,
                "isWinning": false,
                "voters?": ["memberUuid5"]
            },
            {
                "choiceId": "abstain",
                "voteCount": 1,
                "isWinning": false,
                "voters?": ["memberUuid6"]
            }
        ]
    }
  }
}
```

In case where the tie strategy is `none` or `revote`:

```yaml
{
  "event": "voteResult",
  "data": {
    "eventSeqId": "a sequential unique id generated by the server to identify the event",
    "circleUuid": "the uuid of the circle",
    "sessionUuid": "the uuid of the session",
    "voteId": "the id of the vote",
    "result": {
        "allChoices": [
            {
                "choiceId": "uuid-generated-choice-id-1",
                "voteCount": 2,
                "isWinning": false,
                "voters?": ["memberUuid1", "memberUuid2"]
            },
            {
                "choiceId": "uuid-generated-choice-id-2",
                "voteCount": 2,
                "isWinning": false,
                "voters?": ["memberUuid3", "memberUuid4"]
            },
            {
                "choiceId": "uuid-generated-choice-id-3",
                "voteCount": 1,
                "isWinning": false,
                "voters?": ["memberUuid5"]
            },
            {
                "choiceId": "abstain",
                "voteCount": 1,
                "isWinning": false,
                "voters?": ["memberUuid6"]
            }
        ]
    }
  }
}
```

The `voters` field in the `voteResult` event is optional and is only included if the
`anonymousVotes` option is false and `showVotesAfterSessionEnd` option is true.

In case where the tie strategy is `random`, the format is the same as the `all` case, but exactly
one of the tied choices (randomly selected by the server) will have `isWinning: true`. The other
tied choices will have `isWinning: false`.

In case of a revote, the server sends a `voteResult` event for the current round with all tied
choices having `isWinning: false`, then automatically sends a new `voteInfo` event with only the
tied choices for the next revote round. This process repeats until a single winner is determined,
at which point a final `voteResult` is sent with the winning choice having `isWinning: true`.
