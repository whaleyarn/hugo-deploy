# Hugo deploy images

The generic image follows upstream Hugo. The blog image uses the Hugo version
tested with its pinned Blowfish release. The release workflow builds the generic
image first and resolves the blog's base by digest. Keeping a separate blog pin
allows a theme to catch up when Hugo removes a template API.

The theme image builds a small English and Chinese site before publication.
Tags in the existing GHCR package use `1.<run number>.<attempt>-blowfish`.
Each published combination also has a public GitHub deployment record in the
`blog-toolchain` environment. Its payload contains the image tag, image digest,
Hugo version and full upstream theme commit. GitLab reads this record to
update its CI image and local theme together. The record also includes the
Blowfish release version and a second image tag ending in
`-hugo<Hugo major>-blowfish<Blowfish major>`. Both tags resolve to the same
image. The blog uses the second tag to identify upgrades that need review.
A failed build publishes no record.
