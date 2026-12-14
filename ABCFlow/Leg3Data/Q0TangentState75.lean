/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-31019475593 : ℚ) / 1152921504606846976, (31019475403 : ℚ) / 1152921504606846976⟩, ⟨(-14833168083 : ℚ) / 576460752303423488, (29666336157 : ℚ) / 1152921504606846976⟩, ⟨(-28523655071 : ℚ) / 1152921504606846976, (14261827539 : ℚ) / 576460752303423488⟩], ![⟨(-79751177771 : ℚ) / 288230376151711744, (79751177935 : ℚ) / 288230376151711744⟩, ⟨(-66722676449 : ℚ) / 288230376151711744, (266890705813 : ℚ) / 1152921504606846976⟩, ⟨(-127545139821 : ℚ) / 576460752303423488, (127545139821 : ℚ) / 576460752303423488⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state75, box75⟩

end ABCFlow.Leg3Tangent.Q0
