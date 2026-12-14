/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State103
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box103 : Fin 2 → JetChecker.Box := ![![⟨(-466765792159 : ℚ) / 1152921504606846976, (466765791355 : ℚ) / 1152921504606846976⟩, ⟨(-45655522685 : ℚ) / 288230376151711744, (22827761341 : ℚ) / 144115188075855872⟩, ⟨(-9708152205 : ℚ) / 144115188075855872, (77665217643 : ℚ) / 1152921504606846976⟩], ![⟨(-3969003982099 : ℚ) / 1152921504606846976, (3969003982675 : ℚ) / 1152921504606846976⟩, ⟨(-83704542437 : ℚ) / 72057594037927936, (1339272678959 : ℚ) / 1152921504606846976⟩, ⟨(-268491006429 : ℚ) / 576460752303423488, (536982012867 : ℚ) / 1152921504606846976⟩]]

def state103 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state103, box103⟩

end ABCFlow.Leg2Tangent.Q0
