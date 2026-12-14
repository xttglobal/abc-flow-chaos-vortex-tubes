/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-42318624911 : ℚ) / 1152921504606846976, (42318624703 : ℚ) / 1152921504606846976⟩, ⟨(-32521544437 : ℚ) / 1152921504606846976, (32521544427 : ℚ) / 1152921504606846976⟩, ⟨(-36858765261 : ℚ) / 1152921504606846976, (18429382633 : ℚ) / 576460752303423488⟩], ![⟨(-394294639587 : ℚ) / 1152921504606846976, (197147319863 : ℚ) / 576460752303423488⟩, ⟨(-4280821583 : ℚ) / 18014398509481984, (273972581301 : ℚ) / 1152921504606846976⟩, ⟨(-308883370431 : ℚ) / 1152921504606846976, (308883370441 : ℚ) / 1152921504606846976⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state76, box76⟩

end ABCFlow.Leg2Tangent.Q0
