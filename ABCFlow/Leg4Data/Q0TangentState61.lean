/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-5291979465 : ℚ) / 1152921504606846976, (661497201 : ℚ) / 144115188075855872⟩, ⟨(-1354921661 : ℚ) / 576460752303423488, (169365207 : ℚ) / 72057594037927936⟩, ⟨(-703931009 : ℚ) / 288230376151711744, (1407862021 : ℚ) / 576460752303423488⟩], ![⟨(-48094031543 : ℚ) / 288230376151711744, (192376125317 : ℚ) / 1152921504606846976⟩, ⟨(-27385507579 : ℚ) / 1152921504606846976, (27385507577 : ℚ) / 1152921504606846976⟩, ⟨(-27983291333 : ℚ) / 1152921504606846976, (13991645663 : ℚ) / 576460752303423488⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state61, box61⟩

end ABCFlow.Leg4Tangent.Q0
