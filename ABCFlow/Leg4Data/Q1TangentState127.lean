/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-2534232352103 : ℚ) / 576460752303423488, (5068464707087 : ℚ) / 1152921504606846976⟩, ⟨(-816207644213 : ℚ) / 1152921504606846976, (102025955529 : ℚ) / 144115188075855872⟩, ⟨(-245302174419 : ℚ) / 1152921504606846976, (122651087213 : ℚ) / 576460752303423488⟩], ![⟨(-34463699688423 : ℚ) / 1152921504606846976, (34463699684677 : ℚ) / 1152921504606846976⟩, ⟨(-2714150495425 : ℚ) / 576460752303423488, (5428300990851 : ℚ) / 1152921504606846976⟩, ⟨(-1603526655965 : ℚ) / 1152921504606846976, (1603526655969 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state127, box127⟩

end ABCFlow.Leg4Tangent.Q1
