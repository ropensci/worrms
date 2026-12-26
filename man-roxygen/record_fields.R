#' @details
#' Each row describes the WoRMS record identified by `AphiaID`. The
#' `scientificname`, `authority`, `status` and classification columns
#' (`kingdom` through `genus`) describe that record.
#'
#' For a synonym, `valid_AphiaID`, `valid_name` and `valid_authority` identify
#' the accepted name. Its classification can differ. To look up the accepted
#' classification, pass `valid_AphiaID` to [wm_record()].
