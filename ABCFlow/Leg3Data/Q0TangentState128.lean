/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-4548587912417 : ℚ) / 1152921504606846976, (4548587911747 : ℚ) / 1152921504606846976⟩, ⟨(-583854353619 : ℚ) / 1152921504606846976, (583854353637 : ℚ) / 1152921504606846976⟩, ⟨(-19774021543 : ℚ) / 144115188075855872, (79096086179 : ℚ) / 576460752303423488⟩], ![⟨(-17025403894943 : ℚ) / 576460752303423488, (34050807792029 : ℚ) / 1152921504606846976⟩, ⟨(-2140748457763 : ℚ) / 576460752303423488, (4281496915511 : ℚ) / 1152921504606846976⟩, ⟨(-570465404201 : ℚ) / 576460752303423488, (1140930808393 : ℚ) / 1152921504606846976⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state128, box128⟩

end ABCFlow.Leg3Tangent.Q0
