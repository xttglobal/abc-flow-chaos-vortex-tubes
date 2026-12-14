/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-781011923553 : ℚ) / 1152921504606846976, (195252980683 : ℚ) / 288230376151711744⟩, ⟨(-151262160023 : ℚ) / 576460752303423488, (151262160027 : ℚ) / 576460752303423488⟩, ⟨(-63454584495 : ℚ) / 576460752303423488, (3965911531 : ℚ) / 36028797018963968⟩], ![⟨(-754132240863 : ℚ) / 144115188075855872, (1508264482461 : ℚ) / 288230376151711744⟩, ⟨(-1015048320325 : ℚ) / 576460752303423488, (1015048320313 : ℚ) / 576460752303423488⟩, ⟨(-802864864299 : ℚ) / 1152921504606846976, (100358108039 : ℚ) / 144115188075855872⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state104, box104⟩

end ABCFlow.Leg7Tangent.Q3
