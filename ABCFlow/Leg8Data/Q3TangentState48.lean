/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-74749753 : ℚ) / 288230376151711744, (298999103 : ℚ) / 1152921504606846976⟩, ⟨(-63559693 : ℚ) / 1152921504606846976, (31779851 : ℚ) / 576460752303423488⟩, ⟨(-13313415 : ℚ) / 288230376151711744, (26626829 : ℚ) / 576460752303423488⟩], ![⟨(-25777701417 : ℚ) / 1152921504606846976, (3222212695 : ℚ) / 144115188075855872⟩, ⟨(-890331979 : ℚ) / 576460752303423488, (1780663965 : ℚ) / 1152921504606846976⟩, ⟨(-985365411 : ℚ) / 1152921504606846976, (985365411 : ℚ) / 1152921504606846976⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state48, box48⟩

end ABCFlow.Leg8Tangent.Q3
