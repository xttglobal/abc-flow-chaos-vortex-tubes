/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-659183601 : ℚ) / 2251799813685248, (168751002167 : ℚ) / 576460752303423488⟩, ⟨(-38128678849 : ℚ) / 144115188075855872, (305029430815 : ℚ) / 1152921504606846976⟩, ⟨(-65903501125 : ℚ) / 288230376151711744, (131807002241 : ℚ) / 576460752303423488⟩], ![⟨(-1268895998149 : ℚ) / 576460752303423488, (2537791997145 : ℚ) / 1152921504606846976⟩, ⟨(-1008717512953 : ℚ) / 576460752303423488, (63044844559 : ℚ) / 36028797018963968⟩, ⟨(-1657314165929 : ℚ) / 1152921504606846976, (1657314165947 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state109, box109⟩

end ABCFlow.N0ReturnTangent.Q1
