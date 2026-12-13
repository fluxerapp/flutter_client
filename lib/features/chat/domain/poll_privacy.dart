enum PollPrivacy {
  public,
  moderators,
  anonymous;

  static PollPrivacy of({
    required bool anonymous,
    required bool moderatorsSeeVotes,
  }) => !anonymous
      ? PollPrivacy.public
      : moderatorsSeeVotes
      ? PollPrivacy.moderators
      : PollPrivacy.anonymous;
}

typedef PollChannelContext = ({
  bool groupDm,
  bool smallGroup,
  bool moderatorsSeeVotes,
  bool canSeeAnonymousVotes,
});
