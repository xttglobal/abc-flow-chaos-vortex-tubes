/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-233818774453 : ℚ) / 576460752303423488, (467637547201 : ℚ) / 1152921504606846976⟩, ⟨(-34912279197 : ℚ) / 576460752303423488, (69824558387 : ℚ) / 1152921504606846976⟩, ⟨(-41853705363 : ℚ) / 1152921504606846976, (5231713171 : ℚ) / 144115188075855872⟩], ![⟨(-4089494826023 : ℚ) / 1152921504606846976, (4089494824831 : ℚ) / 1152921504606846976⟩, ⟨(-290610772215 : ℚ) / 576460752303423488, (290610772209 : ℚ) / 576460752303423488⟩, ⟨(-173149882487 : ℚ) / 576460752303423488, (173149882489 : ℚ) / 576460752303423488⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state92, box92⟩

end ABCFlow.Leg2Tangent.Q1
