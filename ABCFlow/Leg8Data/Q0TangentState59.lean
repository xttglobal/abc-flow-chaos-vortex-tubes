/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State59
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box59 : Fin 2 → JetChecker.Box := ![![⟨(-4623107425 : ℚ) / 1152921504606846976, (2311553411 : ℚ) / 576460752303423488⟩, ⟨(-1151009661 : ℚ) / 576460752303423488, (287752415 : ℚ) / 144115188075855872⟩, ⟨(-1075157811 : ℚ) / 576460752303423488, (2150315621 : ℚ) / 1152921504606846976⟩], ![⟨(-150277656043 : ℚ) / 1152921504606846976, (150277659487 : ℚ) / 1152921504606846976⟩, ⟨(-21051569417 : ℚ) / 1152921504606846976, (1315723089 : ℚ) / 72057594037927936⟩, ⟨(-19222185701 : ℚ) / 1152921504606846976, (9611092851 : ℚ) / 576460752303423488⟩]]

def state59 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state59, box59⟩

end ABCFlow.Leg8Tangent.Q0
