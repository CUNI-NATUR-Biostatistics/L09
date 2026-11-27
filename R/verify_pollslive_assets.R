#----------------------------------------------------------#
# Verify approved local evidence for the L09 retrieval quiz
#----------------------------------------------------------#

library(here)

here::i_am("R/verify_pollslive_assets.R")

# These images are reviewed teaching inputs. Re-rendering them can change their
# bytes across R sessions and therefore makes immutable synchronization
# unreliable. R/render_pollslive_assets.R stays as their reproducible source;
# local PollsLive preparation verifies the approved bytes instead.
approved_assets <-
  c(
    "l08-koeficienty-interakce.png" =
      "4f3d573eed0f9e530d2afa74f577e6c32dc116ca7ae8d080dd5ce3e3b6e3bce0",
    "l08-ctyri-prumery.png" =
      "02379e6a98d2e124bdfb309a8a674dda47e85f5f5a23a1c57a68656207a0b443",
    "l08-stromy-koeficienty.png" =
      "d31ed3ac6552e1cb315cb38b5a2f24a42c978bc789a381da22ce3c1576ef9037"
  )

asset_paths <-
  here::here("pollslive", "assets", names(approved_assets))

missing_assets <-
  names(approved_assets)[!file.exists(asset_paths)]

if (length(missing_assets) > 0L) {
  stop(
    "Missing approved PollsLive evidence assets: ",
    paste(missing_assets, collapse = ", ")
  )
}

actual_checksums <-
  unname(
    vapply(
      asset_paths,
      digest::digest,
      character(1),
      algo = "sha256",
      file = TRUE
    )
  )

changed_assets <-
  names(approved_assets)[actual_checksums != unname(approved_assets)]

if (length(changed_assets) > 0L) {
  stop(
    "Approved PollsLive evidence assets changed: ",
    paste(changed_assets, collapse = ", ")
  )
}
