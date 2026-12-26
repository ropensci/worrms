#' Get AphiaID from a taxonomic name
#'
#' @export
#' @param name (character) a taxonomic name, required. For
#' `wm_name2id` must be `length(name) == 1`, but for `wm_name2id_`
#' can be `length(name) >= 1`
#' @param marine_only (logical) restrict results to marine taxa. The default
#'   `FALSE` includes non-marine taxa registered in WoRMS.
#' @param extant_only (logical) restrict results to extant taxa. The default
#'   `TRUE` excludes extinct taxa; set to `FALSE` to include extinct taxa.
#' @template curl
#' @template plural
#' @return An integer that is the AphiaID. When using underscore method,
#' a list, named by the input names
#' @details If several records match a name, `wm_name2id()` raises an error.
#'   `wm_name2id_()` warns and skips that name. Use [wm_records_name()] to
#'   inspect the matches.
#' @examples \dontrun{
#' wm_name2id(name = "Rhincodon", marine_only = TRUE)
#' wm_name2id(name = "Crex crex")
#' wm_name2id(name = "Acropora alvarezi", extant_only = FALSE)
#' wm_name2id_(name = c("Rhincodon", "Gadus morhua"))
#' }
wm_name2id <- function(name, marine_only = FALSE, extant_only = TRUE, ...) {
  assert(name, "character")
  assert_len(name, 1)
  assert(marine_only, "logical")
  assert_len(marine_only, 1)
  assert(extant_only, "logical")
  assert_len(extant_only, 1)
  wm_GET(file.path(wm_base(), "AphiaIDByName", name),
         query = cc(list(marine_only = as_log(marine_only),
                         extant_only = as_log(extant_only))), ...)
}

#' @export
#' @rdname wm_name2id
wm_name2id_ <- function(name, marine_only = FALSE, extant_only = TRUE, ...) {
  run_c(name, wm_name2id, marine_only = marine_only,
        extant_only = extant_only, on_error = warning, ...)
}
