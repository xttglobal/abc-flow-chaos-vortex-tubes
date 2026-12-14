/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-6397982633 : ℚ) / 576460752303423488, (12795964963 : ℚ) / 1152921504606846976⟩, ⟨(-9981560669 : ℚ) / 576460752303423488, (19963121333 : ℚ) / 1152921504606846976⟩, ⟨(-8171001733 : ℚ) / 576460752303423488, (1021375217 : ℚ) / 72057594037927936⟩], ![⟨(-90403105201 : ℚ) / 576460752303423488, (90403105721 : ℚ) / 576460752303423488⟩, ⟨(-180585114409 : ℚ) / 1152921504606846976, (22573139303 : ℚ) / 144115188075855872⟩, ⟨(-73412074629 : ℚ) / 576460752303423488, (146824149259 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state70, box70⟩

end ABCFlow.Leg3Tangent.Q0
