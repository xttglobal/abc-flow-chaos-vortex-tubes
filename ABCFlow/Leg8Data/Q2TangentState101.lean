/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-736428472331 : ℚ) / 1152921504606846976, (368214234939 : ℚ) / 576460752303423488⟩, ⟨(-87059494357 : ℚ) / 576460752303423488, (174118988723 : ℚ) / 1152921504606846976⟩, ⟨(-10478089517 : ℚ) / 144115188075855872, (83824716133 : ℚ) / 1152921504606846976⟩], ![⟨(-2717167902213 : ℚ) / 576460752303423488, (5434335803535 : ℚ) / 1152921504606846976⟩, ⟨(-1125727466653 : ℚ) / 1152921504606846976, (562863733331 : ℚ) / 576460752303423488⟩, ⟨(-513199952959 : ℚ) / 1152921504606846976, (256599976477 : ℚ) / 576460752303423488⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state101, box101⟩

end ABCFlow.Leg8Tangent.Q2
