/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State81
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box81 : Fin 2 → JetChecker.Box := ![![⟨(-89080915239 : ℚ) / 1152921504606846976, (44540457067 : ℚ) / 576460752303423488⟩, ⟨(-39667291261 : ℚ) / 1152921504606846976, (39667291255 : ℚ) / 1152921504606846976⟩, ⟨(-65310826237 : ℚ) / 1152921504606846976, (65310826231 : ℚ) / 1152921504606846976⟩], ![⟨(-194893936089 : ℚ) / 288230376151711744, (194893936267 : ℚ) / 288230376151711744⟩, ⟨(-325507598947 : ℚ) / 1152921504606846976, (325507598949 : ℚ) / 1152921504606846976⟩, ⟨(-133619604063 : ℚ) / 288230376151711744, (267239208123 : ℚ) / 576460752303423488⟩]]

def state81 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state81, box81⟩

end ABCFlow.Leg4Tangent.Q3
