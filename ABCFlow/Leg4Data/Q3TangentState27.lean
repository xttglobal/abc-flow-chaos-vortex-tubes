/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State27
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-2061749 : ℚ) / 1152921504606846976, (2061741 : ℚ) / 1152921504606846976⟩, ⟨(-1558439 : ℚ) / 1152921504606846976, (779203 : ℚ) / 576460752303423488⟩, ⟨(-324591 : ℚ) / 1152921504606846976, (20287 : ℚ) / 72057594037927936⟩], ![⟨(-543947983 : ℚ) / 1152921504606846976, (543947997 : ℚ) / 1152921504606846976⟩, ⟨(-101197519 : ℚ) / 288230376151711744, (404790085 : ℚ) / 1152921504606846976⟩, ⟨(-35345669 : ℚ) / 576460752303423488, (70691339 : ℚ) / 1152921504606846976⟩]]

def state27 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state27, box27⟩

end ABCFlow.Leg4Tangent.Q3
