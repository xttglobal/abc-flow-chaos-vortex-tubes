/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-300934397211 : ℚ) / 576460752303423488, (150467199421 : ℚ) / 288230376151711744⟩, ⟨(-108589605081 : ℚ) / 1152921504606846976, (108589605069 : ℚ) / 1152921504606846976⟩, ⟨(-30777078705 : ℚ) / 576460752303423488, (61554157415 : ℚ) / 1152921504606846976⟩], ![⟨(-5186168272079 : ℚ) / 1152921504606846976, (5186168271901 : ℚ) / 1152921504606846976⟩, ⟨(-824707807545 : ℚ) / 1152921504606846976, (824707807551 : ℚ) / 1152921504606846976⟩, ⟨(-27797205661 : ℚ) / 72057594037927936, (444755290575 : ℚ) / 1152921504606846976⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state100, box100⟩

end ABCFlow.Leg2Tangent.Q2
