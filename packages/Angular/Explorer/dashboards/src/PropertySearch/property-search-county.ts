/**
 * @fileoverview County identity, source tier and verification routes for Property Search.
 *
 * Pure and framework-free; imports nothing from property-search-agent-context.ts so the
 * dependency stays one-way (agent-context -> here).
 *
 * 🚨 OWNER OF THE COUNTY-CARD SOURCE NAMES: Indiana_Tax_Expert/scripts/lib/county-card-sources.js.
 * COUNTY_CARD_SOURCE below is the Angular mirror of that file. It carries one entry that file does
 * not -- Marion (49, 'MarionPRC'), whose loader predates the shared module. A county reaches this
 * table only at intake stage S3/S4 (proposals/multi-county-ci-intake.md §7), which is a deliberate,
 * recorded step; adding a county means editing BOTH files AND the CK_Assessment_ComponentSum
 * migration. A live query was considered and rejected: RunView has no DISTINCT/GROUP BY, so
 * "which counties have card data" would cost a ~180k-row scan of CountyAssessorRecord per session,
 * and it still could not label the 91 counties the user has not selected.
 */
import { prcUrl } from '../TaxBudgetProjection/marion-verification';

export const MARION_COUNTY_NUMBER = 49;

/**
 * Counties the Owner Prospects rollup (OwnerPortfolio / OwnerPortfolioParcel, built by
 * scripts/build-owner-portfolios.js) actually covers. Marion commercial only as of the
 * 2026-09-02 run. The Property Search owner columns are gated on this so a Lake or Allen
 * row shows "not covered" rather than a misleading blank -- extend the set when the
 * pipeline is run for another county, and nothing else needs to change.
 */
export const OWNER_PROSPECTS_COUNTIES: ReadonlySet<number> = new Set([MARION_COUNTY_NUMBER]);

export function ownerProspectsCoversCounty(countyNumber: number): boolean {
  return OWNER_PROSPECTS_COUNTIES.has(countyNumber);
}

/**
 * The owner-run lookup behind the Property Search owner columns (final-review I2, 2026-09-28). `IsLatest` is per
 * scope since mj-indiana-tax migration V202609281000 (a Statewide run is latest beside the Marion one), so the query
 * names the Marion scope and asks for 2 rows as a tripwire: two latest Marion runs is an error, never a silent pick.
 */
export const MARION_OWNER_RUN_FILTER = "IsLatest = 1 AND Scope = 'Marion'";
export const MARION_OWNER_RUN_MAX_ROWS = 2;

/** The one latest Marion run's ID from that query's rows; an error (and no ID) when there are two. */
export function pickMarionOwnerRun(rows: readonly { ID: string }[]): { id: string | null; error: string | null } {
  if (rows.length === 1) return { id: rows[0].ID, error: null };
  if (rows.length === 0) return { id: null, error: null }; // never run: the owner columns are simply blank
  return {
    id: null,
    error: `${rows.length} latest Marion owner-portfolio runs are marked IsLatest — refusing to pick one; the owner columns are blank. Clear IsLatest on the older run in indiana_tax.OwnerPortfolioRun.`,
  };
}

/** Appended to every Owner Prospects column tooltip so the coverage limit travels with the column. */
export const OWNER_PROSPECTS_COVERAGE_NOTE =
  ' Owner Prospects covers Marion County only today: in any other county this column is blank because the rollup has not been run there, not because the engine looked and found nothing.';
export const DLGF_SOURCE = 'dlgf_gdb_2025';
export const MARION_FOIA_SOURCE = 'marion_foia_2026';

export const COUNTY_CARD_SOURCE: Readonly<Record<number, string>> = Object.freeze({
  2: 'AllenPRC',
  45: 'LakePRC',
  49: 'MarionPRC',
  71: 'StJosephPRC',
  // xSoft Engage wave 2, added 2026-09-16 -- the same vendor as Lake/St. Joseph, a runbook re-run.
  82: 'VanderburghPRC',
  10: 'ClarkPRC',
  64: 'PorterPRC',
  32: 'HendricksPRC',
  17: 'DeKalbPRC',
  87: 'WarrickPRC',
  42: 'KnoxPRC',
  73: 'ShelbyPRC',
  14: 'DaviessPRC',
  68: 'RandolphPRC',
  65: 'PoseyPRC',
  23: 'FountainPRC',
  // Elkhart, added 2026-09-16 -- Elevate Maps' open S3 bucket, a second single-static-URL
  // vendor alongside Allen's acimap.us (SINGLE_URL_VENDOR_SLUGS below). Card is AY2024, one
  // year behind the DLGF roster -- no per-year conflict (Assessment is keyed per parcel-year;
  // AY2025 still reads DLGF because Elkhart's card has no row for that year).
  20: 'ElkhartPRC',
  // Washington, found by the 2026-09-21 S0 sweep -- xSoft Engage, same vendor/runbook as Lake
  // and St. Joseph (XSOFT_ENGAGE_SLUGS below). Card runs AY2024-2026, one year AHEAD of the
  // DLGF AY2025 roster -- like St. Joseph, not a conflict: the xSoft branch is year-addressed,
  // so it simply serves whichever assessment year the caller asks for.
  88: 'WashingtonPRC',
});

export function countyCardSource(countyNumber: number): string | null {
  return COUNTY_CARD_SOURCE[countyNumber] ?? null;
}

export type CountySourceTier = 'County PRC' | 'DLGF only';

export function countySourceTier(countyNumber: number): CountySourceTier {
  return countyCardSource(countyNumber) ? 'County PRC' : 'DLGF only';
}

// The per-row source precedence that used to live here (assessmentSourceRank / pickAssessmentRow /
// dataSourceLabel, spec §4.3) was retired on 2026-09-22: indiana_tax.ParcelYearHeadline now stores
// the one headline per parcel-year, resolved by the Foundation's shared rule, and Property Search
// reads it (property-search-headline.ts). COUNTY_CARD_SOURCE above remains the county-tier and
// verify-link table only.

/** Spec §6, verbatim. One constant: the banner, the export header line and the export column all read it. */
export const DLGF_NOTATION =
  'Source: Indiana DLGF statewide parcel file — assessment year 2025, as initially determined. ' +
  'This is not the county\'s property record card. Data runs through AY2025.';

export interface CountyOption {
  CountyNumber: number;
  Name: string;
  Slug: string;
  /** C&I (class 300–499) parcel count, measured live; null when the count query failed. */
  CICount: number | null;
  Tier: CountySourceTier;
  /** "Marion — 20,722 C&I · County PRC" */
  Label: string;
}

/**
 * Builds the dropdown options from the 92 County rows and a live per-county C&I tally.
 * Sorted by name so the list reads like a county list, not a DLGF-number list.
 */
export function buildCountyOptions(
  countyRows: Record<string, unknown>[],
  ciCountByCounty: ReadonlyMap<number, number>
): CountyOption[] {
  return countyRows
    .map((r) => {
      const countyNumber = r['CountyNumber'] as number;
      const name = (r['Name'] as string) ?? `County ${countyNumber}`;
      const tier = countySourceTier(countyNumber);
      const count = ciCountByCounty.get(countyNumber) ?? null;
      const countText = count == null ? 'count unavailable' : `${count.toLocaleString('en-US')} C&I`;
      return {
        CountyNumber: countyNumber,
        Name: name,
        Slug: (r['Slug'] as string) ?? '',
        CICount: count,
        Tier: tier,
        Label: `${name} — ${countText} · ${tier}`,
      };
    })
    .sort((a, b) => a.Name.localeCompare(b.Name));
}

/** Tally of C&I parcels per county from a one-column Parcels fetch (CountyNumber only). */
export function tallyCIParcels(parcelRows: Record<string, unknown>[]): Map<number, number> {
  const counts = new Map<number, number>();
  for (const row of parcelRows) {
    const n = row['CountyNumber'] as number;
    if (typeof n !== 'number') continue;
    counts.set(n, (counts.get(n) ?? 0) + 1);
  }
  return counts;
}

/** The C&I class range, one place. Both the county tally and the DLGF data path read it. */
export const CI_CLASS_CODE_FILTER = "PropertyClassCode >= '300' AND PropertyClassCode <= '499'";

/**
 * Parcels-side filter for "the statewide C&I roster": a parcel whose AY2025 DLGF row carries a
 * C&I class code. The class code lives on Assessment, not Parcel -- Parcel.PropertyClassCode is
 * NULL on every row (verified 2026-09-13; the county tally read it and counted nothing, so every
 * label said "count unavailable"). RunView has no GROUP BY, so this pulls one small column for
 * ~202k rows (11.6 s measured) and tallies client-side, deferred off the first paint. The
 * subquery shape is the one property-subclass-analytics already uses. Counts reconcile to the
 * intake rosters exactly (Lake 15,001, St. Joseph 7,454).
 */
export const CI_ROSTER_PARCEL_FILTER =
  `ID IN (SELECT ParcelID FROM indiana_tax.vwAssessments WHERE Source = '${DLGF_SOURCE}' AND ${CI_CLASS_CODE_FILTER})`;

/**
 * Parcels-side filter for "the C&I book as loaded": since the parcel spine (2026-09-27) indiana_tax.Parcel also
 * holds one row per ParcelIndex parcel (Roster 'ParcelIndex', ~3.4M, mostly residential). A Parcels query that
 * searches by owner, address or number must carry this, or residential rows crowd the C&I ones out of a capped
 * result. Value list owned by CK_Parcel_Roster (mj-indiana-tax migration V202609271400).
 */
export const CI_BOOK_PARCEL_CLAUSE = "Roster = 'CIBook'";

export interface VerifyLinkTarget {
  countyNumber: number;
  slug: string;
  parcelNumber: string | null;
  gisParcelNumber: string | null;
  assessmentYear: number | null;
}

export interface CountyVerifyLink {
  label: string;
  /** Null when no link can be built for this county/parcel — see `note`. */
  url: string | null;
  note: string;
  /**
   * The 7-digit Marion County parcel number, when the card is one this project holds a copy of. Marion's report
   * address now answers only a request that arrives from the county's own search page (found 2026-12-22), so a
   * screen opens the held copy by this key (AppealRecommendations/held-card.ts) and keeps `url` for the export.
   * Null for every other county, whose own address still answers.
   */
  heldGis: string | null;
}

/**
 * xSoft Engage counties whose blob route has been CONFIRMED at intake stage S0
 * (proposals/multi-county-ci-intake.md §7). Keyed by County.Slug, which is the DB's own value.
 * A county joins this set when its S0 gate passes -- never on the assumption that a vendor
 * generalises, because a 404 masquerading as a verification route is worse than no link.
 */
export const XSOFT_ENGAGE_SLUGS: ReadonlySet<string> = new Set(['lake', 'stjoseph', 'vanderburgh', 'clark', 'porter', 'hendricks', 'dekalb', 'warrick', 'knox', 'shelby', 'daviess', 'randolph', 'posey', 'fountain', 'washington']);

/**
 * Counties on a single-static-URL vendor CONFIRMED at intake stage S0 -- one route per parcel,
 * no year in the path (Allen's acimap.us; scripts/lib/acimap.js). Unlike XSOFT_ENGAGE_SLUGS, the
 * link built here does NOT depend on target.assessmentYear -- the same URL answers for every
 * year on screen, because the vendor itself publishes only its current card (see
 * data/county_intake/allen/PILOT_FINDINGS.md's "genuinely different vendor shape").
 */
export const SINGLE_URL_VENDOR_SLUGS: ReadonlySet<string> = new Set(['allen', 'elkhart']);

/** "45-07-06-207-002.000-023" from the 18-digit state parcel number. Null when it isn't 18 digits. */
export function toDashedStateParcel(parcelNumber: string | null): string | null {
  const d = (parcelNumber ?? '').replace(/\D/g, '');
  if (d.length !== 18) return null;
  return `${d.slice(0, 2)}-${d.slice(2, 4)}-${d.slice(4, 6)}-${d.slice(6, 9)}-${d.slice(9, 12)}.${d.slice(12, 15)}-${d.slice(15, 18)}`;
}

export function xsoftCardUrl(slug: string, dashedParcel: string, year: number): string {
  return `https://engageblob.blob.core.windows.net/${slug}/pdf/${year}/${dashedParcel}.pdf`;
}

/** Allen's own site: one static, year-less URL per parcel -- the 18-digit number as-is, no dashing. */
export function acimapCardUrl(parcelNumber: string): string {
  return `https://acimap.us/website/prc/${parcelNumber}.pdf`;
}

/** Elkhart's own site (Elevate Maps' open S3 bucket): one static, year-less URL per parcel --
 *  dashed, unlike acimap.us. */
export function elevateMapsCardUrl(dashedParcel: string): string {
  return `https://s3.amazonaws.com/assets.elevatemaps.io/ElkhartIN/PRC/${dashedParcel}.pdf`;
}

/**
 * The route to the county's own document for one parcel, or an honest statement that there
 * isn't one. Marion uses its own report service (keyed by the 7-digit GIS parcel number);
 * xSoft Engage counties serve a static blob PDF per assessment year (keyed by the dashed
 * 18-digit state parcel number). Hamilton's file key (LRSN) is not derivable from the parcel
 * number at all -- that county will always land in the null branch.
 */
export function buildVerifyLink(target: VerifyLinkTarget): CountyVerifyLink {
  const noRoute = (): CountyVerifyLink => ({
    label: 'Property Record Card',
    url: null,
    note: 'not on file — verify at the county',
    heldGis: null,
  });
  if (target.countyNumber === MARION_COUNTY_NUMBER) {
    const gis = (target.gisParcelNumber ?? '').trim();
    return gis ? { label: 'Property Record Card', url: prcUrl(gis), note: 'Marion County Assessor', heldGis: /^\d{7}$/.test(gis) ? gis : null } : noRoute();
  }
  if (XSOFT_ENGAGE_SLUGS.has(target.slug) && target.assessmentYear != null) {
    const dashed = toDashedStateParcel(target.parcelNumber);
    return dashed
      ? { label: `Record Card (AY${target.assessmentYear})`, url: xsoftCardUrl(target.slug, dashed, target.assessmentYear), note: 'xSoft Engage', heldGis: null }
      : noRoute();
  }
  if (SINGLE_URL_VENDOR_SLUGS.has(target.slug)) {
    const digits = (target.parcelNumber ?? '').replace(/\D/g, '');
    if (digits.length !== 18) return noRoute();
    // The label carries no "(AYxxxx)" -- unlike the xSoft link, this one is NOT scoped to the
    // year on screen; it is the vendor's one current card, whatever year that happens to be.
    const url = target.slug === 'elkhart' ? elevateMapsCardUrl(toDashedStateParcel(digits) ?? '') : acimapCardUrl(digits);
    return { label: 'Record Card (current)', url, note: "the county's own site", heldGis: null };
  }
  return noRoute();
}

/** The two row fields a record-card link needs: the county address and, for Marion, the key of our held copy. */
export function verifyRowFields(target: VerifyLinkTarget): { VerifyURL: string | null; VerifyHeldGis: string | null } {
  const link = buildVerifyLink(target);
  return { VerifyURL: link.url, VerifyHeldGis: link.heldGis };
}
