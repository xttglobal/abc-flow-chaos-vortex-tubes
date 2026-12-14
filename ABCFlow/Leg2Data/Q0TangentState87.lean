/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State87
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box87 : Fin 2 → JetChecker.Box := ![![⟨(-249441810133 : ℚ) / 1152921504606846976, (249441809621 : ℚ) / 1152921504606846976⟩, ⟨(-33905123603 : ℚ) / 576460752303423488, (8476280899 : ℚ) / 144115188075855872⟩, ⟨(-22154963 : ℚ) / 562949953421312, (45373364231 : ℚ) / 1152921504606846976⟩], ![⟨(-1093989486453 : ℚ) / 576460752303423488, (1093989486633 : ℚ) / 576460752303423488⟩, ⟨(-567351501449 : ℚ) / 1152921504606846976, (567351501427 : ℚ) / 1152921504606846976⟩, ⟨(-379206469665 : ℚ) / 1152921504606846976, (94801617419 : ℚ) / 288230376151711744⟩]]

def state87 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state87, box87⟩

end ABCFlow.Leg2Tangent.Q0
