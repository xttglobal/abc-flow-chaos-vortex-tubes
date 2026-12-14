/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State33
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box33 : Fin 2 → JetChecker.Box := ![![⟨(-3847683 : ℚ) / 576460752303423488, (480963 : ℚ) / 72057594037927936⟩, ⟨(-507781 : ℚ) / 144115188075855872, (2031139 : ℚ) / 576460752303423488⟩, ⟨(-629831 : ℚ) / 576460752303423488, (1259663 : ℚ) / 1152921504606846976⟩], ![⟨(-1712350415 : ℚ) / 1152921504606846976, (1712350357 : ℚ) / 1152921504606846976⟩, ⟨(-804684903 : ℚ) / 1152921504606846976, (804684871 : ℚ) / 1152921504606846976⟩, ⟨(-171006353 : ℚ) / 1152921504606846976, (10687897 : ℚ) / 72057594037927936⟩]]

def state33 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state33, box33⟩

end ABCFlow.Leg4Tangent.Q1
