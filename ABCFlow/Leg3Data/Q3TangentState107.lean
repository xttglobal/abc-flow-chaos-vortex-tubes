/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-309078919451 : ℚ) / 1152921504606846976, (154539460079 : ℚ) / 576460752303423488⟩, ⟨(-108920466525 : ℚ) / 576460752303423488, (217840933069 : ℚ) / 1152921504606846976⟩, ⟨(-8744951621 : ℚ) / 72057594037927936, (69959612961 : ℚ) / 576460752303423488⟩], ![⟨(-1379555270375 : ℚ) / 576460752303423488, (2759110538935 : ℚ) / 1152921504606846976⟩, ⟨(-841959361067 : ℚ) / 576460752303423488, (1683918722167 : ℚ) / 1152921504606846976⟩, ⟨(-1021857749515 : ℚ) / 1152921504606846976, (255464437373 : ℚ) / 288230376151711744⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state107, box107⟩

end ABCFlow.Leg3Tangent.Q3
