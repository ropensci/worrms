#' Get complete AphiaRecord for an AphiaID
#'
#' @export
#' @param id (numeric/integer) 1 to 50 AphiaIDs per request.
#' @param name (character) taxonomic names for the deprecated `wm_record_`.
#' @template curl
#' @template record_fields
#' @return A tibble of WoRMS records. The deprecated `wm_record_` returns
#' a named list of results.
#' @examples \dontrun{
#' wm_record(id = 105706)
#' ids <- c(105706, 126436)
#' wm_record(id = ids)
#'
#' # For longer vectors, split the IDs into batches of up to 50.
#' batches <- split(ids, ceiling(seq_along(ids) / 50))
#' records <- do.call(rbind, lapply(batches, wm_record))
#' }
wm_record <- function(id, ...) {
  assert(id, c("numeric", "integer"))
  args <- stats::setNames(as.list(id), rep('aphiaids[]', length(id)))
  wm_GET(file.path(wm_base(), "AphiaRecordsByAphiaIDs"),
    query = args, ...)
}

#' @export
#' @rdname wm_record
wm_record_ <- function(id = NULL, name = NULL, ...) {
  .Deprecated(msg="wm_record_ is deprecated; wm_record now does >1 id")
  id <- id_name(id, name)
  run_c(id, wm_record, on_error = warning, ...)
}
