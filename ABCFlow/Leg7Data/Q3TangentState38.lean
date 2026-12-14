/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-16083377 : ℚ) / 576460752303423488, (16083367 : ℚ) / 576460752303423488⟩, ⟨(-2904465 : ℚ) / 288230376151711744, (2904463 : ℚ) / 288230376151711744⟩, ⟨(-5109943 : ℚ) / 1152921504606846976, (5109943 : ℚ) / 1152921504606846976⟩], ![⟨(-1179877787 : ℚ) / 288230376151711744, (2359755613 : ℚ) / 576460752303423488⟩, ⟨(-656552045 : ℚ) / 576460752303423488, (1313104105 : ℚ) / 1152921504606846976⟩, ⟨(-183281091 : ℚ) / 576460752303423488, (366562183 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state38, box38⟩

end ABCFlow.Leg7Tangent.Q3
