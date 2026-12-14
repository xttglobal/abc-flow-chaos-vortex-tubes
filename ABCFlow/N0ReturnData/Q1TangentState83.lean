/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-19774991029 : ℚ) / 144115188075855872, (79099964371 : ℚ) / 576460752303423488⟩, ⟨(-63694133665 : ℚ) / 1152921504606846976, (31847066841 : ℚ) / 576460752303423488⟩, ⟨(-65627279589 : ℚ) / 1152921504606846976, (65627279575 : ℚ) / 1152921504606846976⟩], ![⟨(-644130514191 : ℚ) / 576460752303423488, (1288261029057 : ℚ) / 1152921504606846976⟩, ⟨(-493501552133 : ℚ) / 1152921504606846976, (493501552123 : ℚ) / 1152921504606846976⟩, ⟨(-507853900835 : ℚ) / 1152921504606846976, (507853900851 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state83, box83⟩

end ABCFlow.N0ReturnTangent.Q1
