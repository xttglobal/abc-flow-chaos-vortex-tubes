/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State10
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box10 : Fin 2 → JetChecker.Box := ![![⟨(-125247 : ℚ) / 1152921504606846976, (1957 : ℚ) / 18014398509481984⟩, ⟨(-83377 : ℚ) / 576460752303423488, (83377 : ℚ) / 576460752303423488⟩, ⟨(-61945 : ℚ) / 1152921504606846976, (7743 : ℚ) / 144115188075855872⟩], ![⟨(-596021 : ℚ) / 576460752303423488, (596021 : ℚ) / 576460752303423488⟩, ⟨(-1585989 : ℚ) / 1152921504606846976, (792993 : ℚ) / 576460752303423488⟩, ⟨(-598555 : ℚ) / 1152921504606846976, (299277 : ℚ) / 576460752303423488⟩]]

def state10 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state10, box10⟩

end ABCFlow.Leg6Tangent.Q0
