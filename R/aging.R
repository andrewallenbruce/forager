#' Apply 30-Day Aging Bins
#'
#' @template args-df-default
#' @param ndays `<dbl>` column of counts of days elapsed to bin by
#' @param bin_type `<chr>` string specifying the bin type; one of "chop", "cut" or "ivs"
#' @template returns-default
#' @examples
#' mock_claims(1000) |>
#'   dplyr::mutate(
#'     dar = dplyr::if_else(
#'       !is.na(date_rec),
#'       as.integer(date_rec - date_srv),
#'       as.integer(date_adj - date_srv)
#'     )
#'   ) |>
#'   bin_aging("dar", "chop") |>
#'   dplyr::summarise(
#'     n_claims = dplyr::n(),
#'     balance = sum(balance, na.rm = TRUE),
#'     .by = c(aging_bin)
#'   )
#'
#' mock_claims(100)[c(
#'   "date_srv",
#'   "charges",
#'   "payer"
#' )] |>
#'   days_between("date_srv") |>
#'   bin_aging("days_elapsed")
#'
#' load_ex("aging_ex") |>
#'   dplyr::select(dos, charges, ins_name) |>
#'   days_between("dos") |>
#'   bin_aging("days_elapsed") |>
#'   dplyr::arrange(aging_bin) |>
#'   dplyr::group_by(
#'     year = clock::get_year(dos),
#'     month = clock::date_month_factor(dos),
#'   ) |>
#'   janitor::tabyl(ins_name, aging_bin, year)
#' @export
bin_aging <- function(.data, ndays, bin_type = c("case", "chop")) {
  bin_type <- rlang::arg_match(bin_type, c("case", "chop"))

  if (bin_type == "chop") {
    return(
      collapse::av(
        .data,
        aging_bin = santoku::chop_width(
          x = .data[[ndays]],
          width = 30L,
          start = 0L,
          left = FALSE,
          close_end = FALSE
        )
      )
    )
  }

  .data <- collapse::av(
    .data,
    aging_bin = cheapr::case(
      .data[[ndays]] >= 0L & .data[[ndays]] <= 30L ~ "0-30",
      .data[[ndays]] >= 31L & .data[[ndays]] <= 60L ~ "31-60",
      .data[[ndays]] >= 61L & .data[[ndays]] <= 90L ~ "61-90",
      .data[[ndays]] >= 91L & .data[[ndays]] <= 120L ~ "91-120",
      .data[[ndays]] >= 121L ~ "121+",
      .default = NA_character_
    )
  )

  collapse::gv(.data, "aging_bin") <- cheapr::as_factor(
    collapse::gv(.data, "aging_bin")
  )
  return(.data)
}

#' Calculate Number of Days Between Two Dates
#'
#' @template args-df-default
#' @param from `[character]` column of start dates
#' @param to `[character]` column of end dates
#' @template returns-default
#' @examples
#' mock_claims(100)[c("date_srv", "charges", "payer")] |>
#'   days_between("date_srv")
#' @export
days_between <- function(.data, from, to = clock::date_today("")) {
  collapse::av(
    .data,
    days_elapsed = clock::date_count_between(.data[[from]], to, "day")
  ) |>
    .add_class()
}
