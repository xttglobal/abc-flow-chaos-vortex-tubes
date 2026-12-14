/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-225109645513 : ℚ) / 1152921504606846976, (112554823333 : ℚ) / 576460752303423488⟩, ⟨(-62341901169 : ℚ) / 1152921504606846976, (31170950583 : ℚ) / 576460752303423488⟩, ⟨(-42325388199 : ℚ) / 1152921504606846976, (42325388203 : ℚ) / 1152921504606846976⟩], ![⟨(-264070327417 : ℚ) / 144115188075855872, (2112562620529 : ℚ) / 1152921504606846976⟩, ⟨(-557196076723 : ℚ) / 1152921504606846976, (557196076723 : ℚ) / 1152921504606846976⟩, ⟨(-94469318281 : ℚ) / 288230376151711744, (377877273123 : ℚ) / 1152921504606846976⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state87, box87⟩

end ABCFlow.Leg3Tangent.Q1
