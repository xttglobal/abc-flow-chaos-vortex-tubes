/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-113111245701 : ℚ) / 1152921504606846976, (56555622011 : ℚ) / 576460752303423488⟩, ⟨(-55443852025 : ℚ) / 1152921504606846976, (55443852011 : ℚ) / 1152921504606846976⟩, ⟨(-42073407369 : ℚ) / 576460752303423488, (42073407365 : ℚ) / 576460752303423488⟩], ![⟨(-916096628617 : ℚ) / 1152921504606846976, (458048314397 : ℚ) / 576460752303423488⟩, ⟨(-26515298147 : ℚ) / 72057594037927936, (212122385177 : ℚ) / 576460752303423488⟩, ⟨(-320963910559 : ℚ) / 576460752303423488, (160481955281 : ℚ) / 288230376151711744⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state80, box80⟩

end ABCFlow.Leg7Tangent.Q1
