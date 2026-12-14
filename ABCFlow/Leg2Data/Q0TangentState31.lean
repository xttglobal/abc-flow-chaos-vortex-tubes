/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State31
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box31 : Fin 2 → JetChecker.Box := ![![⟨(-2662237 : ℚ) / 576460752303423488, (665559 : ℚ) / 144115188075855872⟩, ⟨(-3457721 : ℚ) / 1152921504606846976, (432213 : ℚ) / 144115188075855872⟩, ⟨(-920007 : ℚ) / 1152921504606846976, (920007 : ℚ) / 1152921504606846976⟩], ![⟨(-1113625073 : ℚ) / 1152921504606846976, (1113625081 : ℚ) / 1152921504606846976⟩, ⟨(-673370847 : ℚ) / 1152921504606846976, (336685425 : ℚ) / 576460752303423488⟩, ⟨(-130786015 : ℚ) / 1152921504606846976, (4087063 : ℚ) / 36028797018963968⟩]]

def state31 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state31, box31⟩

end ABCFlow.Leg2Tangent.Q0
