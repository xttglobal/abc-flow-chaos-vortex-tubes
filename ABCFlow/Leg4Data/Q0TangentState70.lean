/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-7142221373 : ℚ) / 576460752303423488, (14284441585 : ℚ) / 1152921504606846976⟩, ⟨(-10421348121 : ℚ) / 576460752303423488, (2605337029 : ℚ) / 144115188075855872⟩, ⟨(-4572345083 : ℚ) / 288230376151711744, (18289380335 : ℚ) / 1152921504606846976⟩], ![⟨(-207529927441 : ℚ) / 1152921504606846976, (103764963455 : ℚ) / 576460752303423488⟩, ⟨(-43124567753 : ℚ) / 288230376151711744, (86249135503 : ℚ) / 576460752303423488⟩, ⟨(-75206931145 : ℚ) / 576460752303423488, (150413862281 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state70, box70⟩

end ABCFlow.Leg4Tangent.Q0
