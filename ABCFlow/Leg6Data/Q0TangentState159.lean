/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State159
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box159 : Fin 2 → JetChecker.Box := ![![⟨(-266012024027 : ℚ) / 72057594037927936, (8312875771 : ℚ) / 2251799813685248⟩, ⟨(-25134999939 : ℚ) / 72057594037927936, (402159999085 : ℚ) / 1152921504606846976⟩, ⟨(-129917467749 : ℚ) / 576460752303423488, (259834935503 : ℚ) / 1152921504606846976⟩], ![⟨(-5394637619619 : ℚ) / 144115188075855872, (43157100955137 : ℚ) / 1152921504606846976⟩, ⟨(-292327594689 : ℚ) / 144115188075855872, (2338620757509 : ℚ) / 1152921504606846976⟩, ⟨(-700838102359 : ℚ) / 576460752303423488, (700838102357 : ℚ) / 576460752303423488⟩]]

def state159 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state159, box159⟩

end ABCFlow.Leg6Tangent.Q0
