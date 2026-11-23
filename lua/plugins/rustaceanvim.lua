-- Override LazyVim's rust extra defaults, which are too aggressive for large
-- workspaces (e.g. burn: 34 crates, every GPU backend behind a feature flag).
--
-- LazyVim sets cargo.allFeatures = true. On burn that enables cuda, rocm, tch,
-- candle-cuda, metal, vulkan, wgpu and blas-openblas simultaneously, which
-- explodes the dependency graph and makes checkOnSave run
-- `cargo check --all-features --workspace` across the whole tree.
return {
  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        default_settings = {
          ["rust-analyzer"] = {
            cargo = {
              allFeatures = false,
              features = {}, -- default features only
              -- Keep rust-analyzer out of the target dir used by terminal
              -- cargo, so the two don't block on the same lock.
              targetDir = true,
              buildScripts = { enable = true },
            },
            check = {
              command = "check",
              workspace = false, -- -p <current crate> instead of --workspace
              allTargets = false,
            },
            cachePriming = {
              numThreads = 4,
            },
            numThreads = 6,
          },
        },
      },
    },
  },
}
