/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State73
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box73 : Fin 2 → JetChecker.Box := ![![⟨(-10214009499 : ℚ) / 576460752303423488, (10214009785 : ℚ) / 576460752303423488⟩, ⟨(-27727972193 : ℚ) / 1152921504606846976, (866499131 : ℚ) / 36028797018963968⟩, ⟨(-10613790439 : ℚ) / 576460752303423488, (10613790439 : ℚ) / 576460752303423488⟩], ![⟨(-115281925081 : ℚ) / 576460752303423488, (115281925375 : ℚ) / 576460752303423488⟩, ⟨(-125061452223 : ℚ) / 576460752303423488, (125061452225 : ℚ) / 576460752303423488⟩, ⟨(-190234017149 : ℚ) / 1152921504606846976, (95117008575 : ℚ) / 576460752303423488⟩]]

def state73 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state73, box73⟩

end ABCFlow.Leg3Tangent.Q1
