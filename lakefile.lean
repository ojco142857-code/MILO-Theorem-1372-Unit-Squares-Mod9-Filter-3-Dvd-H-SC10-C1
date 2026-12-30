import Lake
open Lake DSL

package «Teorema1372CuadradosMod9SC10» where
  moreServerArgs := #["-DautoImplicit=false"]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib «Teorema1372CuadradosMod9SC10» where
  roots := #[`Teorema1372CuadradosMod9SC10, `Teorema1372CuadradosMod9SC10Verificado]
