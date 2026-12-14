/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-841185571815 : ℚ) / 1152921504606846976, (210296392741 : ℚ) / 288230376151711744⟩, ⟨(-714932725943 : ℚ) / 1152921504606846976, (714932725965 : ℚ) / 1152921504606846976⟩, ⟨(-387114742239 : ℚ) / 1152921504606846976, (756083481 : ℚ) / 2251799813685248⟩], ![⟨(-2958551614937 : ℚ) / 576460752303423488, (2958551614735 : ℚ) / 576460752303423488⟩, ⟨(-4778353671373 : ℚ) / 1152921504606846976, (4778353671349 : ℚ) / 1152921504606846976⟩, ⟨(-2534783569813 : ℚ) / 1152921504606846976, (2534783569757 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state117, box117⟩

end ABCFlow.Leg4Tangent.Q0
