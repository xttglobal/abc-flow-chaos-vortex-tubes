/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-6666877 : ℚ) / 72057594037927936, (53335015 : ℚ) / 576460752303423488⟩, ⟨(-11414439 : ℚ) / 576460752303423488, (1426805 : ℚ) / 72057594037927936⟩, ⟨(-8206955 : ℚ) / 576460752303423488, (16413909 : ℚ) / 1152921504606846976⟩], ![⟨(-6477170951 : ℚ) / 576460752303423488, (6477170871 : ℚ) / 576460752303423488⟩, ⟨(-41341037 : ℚ) / 36028797018963968, (661456587 : ℚ) / 576460752303423488⟩, ⟨(-561679573 : ℚ) / 1152921504606846976, (561679573 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state44, box44⟩

end ABCFlow.Leg2Tangent.Q3
