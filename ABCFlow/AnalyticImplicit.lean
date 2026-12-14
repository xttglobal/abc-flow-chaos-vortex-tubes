/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.ImplicitFunction.ProdDomain
import Mathlib.Analysis.Calculus.FDeriv.Analytic

/-! Analytic regularity of mathlib's actual implicit-function construction.
This uses the proved analytic inverse theorem and the same local inverse
as the strict differentiability theorem; no new choice of an implicit germ
and no additional regularity assumption on that germ is introduced.
-/

set_option autoImplicit false

open scoped Topology

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F] [CompleteSpace F]
  {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G] [CompleteSpace G]

namespace ImplicitFunctionData

theorem analyticAt_implicitFunction (φ : ImplicitFunctionData 𝕜 E F G)
    (hl : AnalyticAt 𝕜 φ.leftFun φ.pt) (hr : AnalyticAt 𝕜 φ.rightFun φ.pt) :
    AnalyticAt 𝕜 (fun p : F × G => φ.implicitFunction p.1 p.2) (φ.prodFun φ.pt) := by
  change AnalyticAt 𝕜 φ.toOpenPartialHomeomorph.symm (φ.toOpenPartialHomeomorph φ.pt)
  exact φ.toOpenPartialHomeomorph.analyticAt_symm'
    φ.pt_mem_toOpenPartialHomeomorph_source (hl.prod hr)
    φ.hasStrictFDerivAt.hasFDerivAt.fderiv

end ImplicitFunctionData

namespace HasStrictFDerivAt

theorem analyticAt_implicitFunctionOfProdDomain {u : E × F} {f : E × F → G}
    {D : E × F →L[𝕜] G} (hd : HasStrictFDerivAt f D u)
    (hf : AnalyticAt 𝕜 f u) (hi : (D ∘L ContinuousLinearMap.inr 𝕜 E F).IsInvertible) :
    AnalyticAt 𝕜 (hd.implicitFunctionOfProdDomain hi) u.1 := by
  let φ := hd.implicitFunctionDataOfProdDomain hi
  have ha := φ.analyticAt_implicitFunction hf analyticAt_fst
  have hp : AnalyticAt 𝕜 (fun x : E => (f u, x)) u.1 :=
    analyticAt_const.prod analyticAt_id
  have hc := ha.comp (f := fun x : E => (f u, x)) (x := u.1) hp
  exact AnalyticAt.comp (f := fun x : E => φ.implicitFunction (f u) x)
    (g := fun v : E × F => v.2) analyticAt_snd hc

end HasStrictFDerivAt

