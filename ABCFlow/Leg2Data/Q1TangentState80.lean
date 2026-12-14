/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-81858183337 : ℚ) / 1152921504606846976, (40929091455 : ℚ) / 576460752303423488⟩, ⟨(-36502081935 : ℚ) / 1152921504606846976, (18251040963 : ℚ) / 576460752303423488⟩, ⟨(-28198095441 : ℚ) / 576460752303423488, (28198095445 : ℚ) / 576460752303423488⟩], ![⟨(-729917801719 : ℚ) / 1152921504606846976, (729917801417 : ℚ) / 1152921504606846976⟩, ⟨(-306811913205 : ℚ) / 1152921504606846976, (76702978299 : ℚ) / 288230376151711744⟩, ⟨(-236434073201 : ℚ) / 576460752303423488, (472868146409 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state80, box80⟩

end ABCFlow.Leg2Tangent.Q1
