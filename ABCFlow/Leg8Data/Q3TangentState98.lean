/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-424677313255 : ℚ) / 576460752303423488, (849354627377 : ℚ) / 1152921504606846976⟩, ⟨(-55409313455 : ℚ) / 576460752303423488, (27704656729 : ℚ) / 288230376151711744⟩, ⟨(-38852131051 : ℚ) / 576460752303423488, (4856516381 : ℚ) / 72057594037927936⟩], ![⟨(-3168850004553 : ℚ) / 576460752303423488, (3168850005265 : ℚ) / 576460752303423488⟩, ⟨(-750439377727 : ℚ) / 1152921504606846976, (750439377723 : ℚ) / 1152921504606846976⟩, ⟨(-509502268555 : ℚ) / 1152921504606846976, (31843891785 : ℚ) / 72057594037927936⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state98, box98⟩

end ABCFlow.Leg8Tangent.Q3
