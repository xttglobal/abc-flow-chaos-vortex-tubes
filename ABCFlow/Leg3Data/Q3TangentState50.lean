/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-374050287 : ℚ) / 1152921504606846976, (187025263 : ℚ) / 576460752303423488⟩, ⟨(-42058821 : ℚ) / 576460752303423488, (42058823 : ℚ) / 576460752303423488⟩, ⟨(-36493995 : ℚ) / 576460752303423488, (72987989 : ℚ) / 1152921504606846976⟩], ![⟨(-17814337501 : ℚ) / 576460752303423488, (35628674431 : ℚ) / 1152921504606846976⟩, ⟨(-2102210887 : ℚ) / 1152921504606846976, (525552717 : ℚ) / 288230376151711744⟩, ⟨(-1304500593 : ℚ) / 1152921504606846976, (1304500593 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state50, box50⟩

end ABCFlow.Leg3Tangent.Q3
