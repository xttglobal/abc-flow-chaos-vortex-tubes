/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-515082830387 : ℚ) / 1152921504606846976, (64385353687 : ℚ) / 144115188075855872⟩, ⟨(-617403675457 : ℚ) / 1152921504606846976, (308701837733 : ℚ) / 576460752303423488⟩, ⟨(-427981556909 : ℚ) / 1152921504606846976, (427981556945 : ℚ) / 1152921504606846976⟩], ![⟨(-1838429451 : ℚ) / 562949953421312, (58829742425 : ℚ) / 18014398509481984⟩, ⟨(-4151670792585 : ℚ) / 1152921504606846976, (2075835396293 : ℚ) / 576460752303423488⟩, ⟨(-700994787175 : ℚ) / 288230376151711744, (2803979148637 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state115, box115⟩

end ABCFlow.Leg4Tangent.Q0
