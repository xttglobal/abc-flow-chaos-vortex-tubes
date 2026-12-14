/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-10760827049 : ℚ) / 1152921504606846976, (1345102971 : ℚ) / 144115188075855872⟩, ⟨(-8907275605 : ℚ) / 1152921504606846976, (8907275597 : ℚ) / 1152921504606846976⟩, ⟨(-8486525721 : ℚ) / 1152921504606846976, (8486525721 : ℚ) / 1152921504606846976⟩], ![⟨(-240711496399 : ℚ) / 1152921504606846976, (240711498553 : ℚ) / 1152921504606846976⟩, ⟨(-39183131397 : ℚ) / 576460752303423488, (78366262795 : ℚ) / 1152921504606846976⟩, ⟨(-74258146915 : ℚ) / 1152921504606846976, (37129073457 : ℚ) / 576460752303423488⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state65, box65⟩

end ABCFlow.Leg4Tangent.Q3
