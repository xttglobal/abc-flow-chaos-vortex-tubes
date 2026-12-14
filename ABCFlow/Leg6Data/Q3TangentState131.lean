/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State131
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box131 : Fin 2 → JetChecker.Box := ![![⟨(-14806667029 : ℚ) / 36028797018963968, (473813343817 : ℚ) / 1152921504606846976⟩, ⟨(-112211874045 : ℚ) / 1152921504606846976, (112211874043 : ℚ) / 1152921504606846976⟩, ⟨(-72111517857 : ℚ) / 1152921504606846976, (72111517857 : ℚ) / 1152921504606846976⟩], ![⟨(-7096975134021 : ℚ) / 1152921504606846976, (3548487566867 : ℚ) / 576460752303423488⟩, ⟨(-457026015575 : ℚ) / 576460752303423488, (914052031117 : ℚ) / 1152921504606846976⟩, ⟨(-56900018959 : ℚ) / 144115188075855872, (113800037917 : ℚ) / 288230376151711744⟩]]

def state131 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state131, box131⟩

end ABCFlow.Leg6Tangent.Q3
