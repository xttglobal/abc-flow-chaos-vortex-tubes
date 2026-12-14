/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-28696671 : ℚ) / 1152921504606846976, (3587081 : ℚ) / 144115188075855872⟩, ⟨(-9226175 : ℚ) / 1152921504606846976, (2306539 : ℚ) / 288230376151711744⟩, ⟨(-4320013 : ℚ) / 1152921504606846976, (4320015 : ℚ) / 1152921504606846976⟩], ![⟨(-4560885787 : ℚ) / 1152921504606846976, (4560885807 : ℚ) / 1152921504606846976⟩, ⟨(-537883977 : ℚ) / 576460752303423488, (537883977 : ℚ) / 576460752303423488⟩, ⟨(-305344971 : ℚ) / 1152921504606846976, (76336243 : ℚ) / 288230376151711744⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state38, box38⟩

end ABCFlow.Leg2Tangent.Q0
