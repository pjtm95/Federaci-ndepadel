export type TournamentRow = {
  id: number;
  slug: string;
  name: string;
  city: string;
  venue: string;
  start_date: string;
  end_date: string;
  status: string;
  featured: boolean;
  registration_open: boolean;
  description: string;
  scope: string;
  country: string;
  currency: string;
  external_url: string;
  federated_required: boolean;
  dates_text: string;
  prize_notes: string;
  prize_purse_cash: number | null;
  format_text: string;
  organizer: string;
  archive: boolean;
};

export type TournamentLinkRow = {
  id: number;
  tournament_id: number;
  label: string;
  url: string;
  sort_order: number;
};

export type TournamentResultRow = {
  id: number;
  tournament_id: number;
  category: string;
  round_label: string;
  place: string;
  pair_label: string;
  opponent_label: string;
  score_text: string;
  result_status: string;
  match_date: string | null;
  court: string;
  notes: string;
  sort_order: number;
};

export type CategoryRow = {
  id: number;
  tournament_id: number;
  name: string;
  slug: string;
  sort_order: number;
  max_pairs: number;
  prize_first: number;
  prize_second: number;
  accent: string;
};

export type CourtRow = {
  id: number;
  tournament_id: number;
  name: string;
  sort_order: number;
};

export type SponsorRow = {
  id: number;
  tournament_id: number | null;
  name: string;
  tier: string;
  accent: string;
  sort_order: number;
};

export type GroupRow = {
  id: number;
  tournament_id: number;
  category_id: number;
  name: string;
  sort_order: number;
};

export type PairRow = {
  id: number;
  tournament_id: number;
  category_id: number;
  player1_name: string;
  player2_name: string;
  phone: string;
  club: string;
  city: string;
  notes: string;
  payment_status: string;
  group_id: number | null;
  seed: number | null;
  player1_account_id?: number | null;
  player2_account_id?: number | null;
};

export type MatchRow = {
  id: number;
  tournament_id: number;
  category_id: number;
  group_id: number | null;
  phase: string;
  round_label: string;
  match_order: number;
  court_id: number | null;
  day_number: number;
  scheduled_time: string;
  pair1_id: number | null;
  pair2_id: number | null;
  pair1_label: string;
  pair2_label: string;
  set1_p1: number | null;
  set1_p2: number | null;
  set2_p1: number | null;
  set2_p2: number | null;
  tb_p1: number | null;
  tb_p2: number | null;
  winner_pair_id: number | null;
  status: string;
  next_match_id: number | null;
  next_slot: number | null;
  loser_next_match_id: number | null;
  loser_next_slot: number | null;
};

export type PublicPair = Omit<PairRow, "phone" | "notes">;

export type TournamentBundle = {
  tournament: TournamentRow;
  categories: CategoryRow[];
  courts: CourtRow[];
  sponsors: SponsorRow[];
  groups: GroupRow[];
  pairs: PairRow[];
  matches: MatchRow[];
  links: TournamentLinkRow[];
  results: TournamentResultRow[];
};
