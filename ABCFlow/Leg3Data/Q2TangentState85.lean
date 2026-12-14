/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-170248463389 : ℚ) / 1152921504606846976, (170248462013 : ℚ) / 1152921504606846976⟩, ⟨(-59290606295 : ℚ) / 1152921504606846976, (3705662893 : ℚ) / 72057594037927936⟩, ⟨(-48828628011 : ℚ) / 1152921504606846976, (48828628013 : ℚ) / 1152921504606846976⟩], ![⟨(-400924225501 : ℚ) / 288230376151711744, (801848451075 : ℚ) / 576460752303423488⟩, ⟨(-530921746483 : ℚ) / 1152921504606846976, (265460873237 : ℚ) / 576460752303423488⟩, ⟨(-853075439 : ℚ) / 2251799813685248, (436774624773 : ℚ) / 1152921504606846976⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state85, box85⟩

end ABCFlow.Leg3Tangent.Q2
