/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State32
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box32 : Fin 2 → JetChecker.Box := ![![⟨(-5973093 : ℚ) / 1152921504606846976, (2986547 : ℚ) / 576460752303423488⟩, ⟨(-3515763 : ℚ) / 1152921504606846976, (1757879 : ℚ) / 576460752303423488⟩, ⟨(-1007703 : ℚ) / 1152921504606846976, (1007701 : ℚ) / 1152921504606846976⟩], ![⟨(-86123621 : ℚ) / 72057594037927936, (688988971 : ℚ) / 576460752303423488⟩, ⟨(-739960029 : ℚ) / 1152921504606846976, (739960025 : ℚ) / 1152921504606846976⟩, ⟨(-74998603 : ℚ) / 576460752303423488, (149997203 : ℚ) / 1152921504606846976⟩]]

def state32 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state32, box32⟩

end ABCFlow.Leg4Tangent.Q2
