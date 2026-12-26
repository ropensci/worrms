#' Get records for one or more taxonomic names
#'
#' @export
#' @param name (character) one or more taxonomic names.
#' @param marine_only (logical) marine only or not. default: `TRUE`
#' @param extant_only (logical) extant only or not. default: `TRUE`
#' @template curl
#' @template record_fields
#' @note there is no underscore method like other functions in this package
#' as this is the plural version for [wm_records_name()]
#' @return A list of tibbles, one per input name.
#' @examples \dontrun{
#' wm_records_names(name = 'Leucophaeus scoresbii')
#' wm_records_names(name = c('Leucophaeus scoresbii', 'Coryphaena'))
#' wm_records_names(name = 'Acropora alvarezi', extant_only = FALSE)
#'
#' # Compare the genus recorded for a synonym with its accepted genus.
#' synonym <- wm_records_names("Gadus aeglefinus")[[1]]
#' synonym$genus  # Gadus
#' accepted <- wm_record(synonym$valid_AphiaID)
#' accepted$genus  # Melanogrammus
#' }
wm_records_names <- function(name, marine_only = TRUE, extant_only = TRUE, ...) {
  assert(name, "character")
  assert(marine_only, "logical")
  assert(extant_only, "logical")
  assert_len(extant_only, 1)

  args <- cc(list(
    marine_only = as_log(marine_only),
    extant_only = as_log(extant_only)
  ))
  args <- c(args,
            stats::setNames(as.list(name),
                            rep('scientificnames[]',
                                length(name))))
  result <- wm_GET(file.path(wm_base(), "AphiaRecordsByNames"),
         query = args, ...)
  if (identical(result, tibble::tibble())) {
    rep(list(tibble::data_frame()), length(name))
  } else {
    result
  }
}
