#' Get AphiaRecords for a given taxonRankID
#'
#' @export
#' @param rank_id (numeric/integer) a rank id
#' @param id (numeric/integer) an optional AphiaID to restrict the results
#' to a parent taxon.
#' @param offset (integer) one-based position of the first record to return.
#' After a full page of 50 records, use `offset = 51` to start the next page.
#' @template curl
#' @template record_fields
#' @return A tibble of WoRMS records.
#' @examples \dontrun{
#' wm_records_rank(rank_id = 220, id = 14260)
#' wm_records_rank(rank_id = 220, id = 14260, offset = 51)
#' }
wm_records_rank <- function(rank_id, id = NULL, offset = 1, ...) {
  assert(rank_id, c("numeric", "integer"))
  assert(id, c("numeric", "integer"))
  assert(offset, c("numeric", "integer"))
  assert_len(rank_id, 1)
  assert_len(id, 1)
  wm_GET(file.path(wm_base(), "AphiaRecordsByTaxonRankID", rank_id), 
    query = cc(list(belongsTo = id, offset = offset)), ...)
}
