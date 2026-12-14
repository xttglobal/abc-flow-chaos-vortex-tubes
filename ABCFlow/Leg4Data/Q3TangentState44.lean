/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-92398427 : ℚ) / 1152921504606846976, (92398141 : ℚ) / 1152921504606846976⟩, ⟨(-4858877 : ℚ) / 288230376151711744, (19435479 : ℚ) / 1152921504606846976⟩, ⟨(-13921723 : ℚ) / 1152921504606846976, (13921723 : ℚ) / 1152921504606846976⟩], ![⟨(-12865549165 : ℚ) / 1152921504606846976, (1608193669 : ℚ) / 144115188075855872⟩, ⟨(-1293013999 : ℚ) / 1152921504606846976, (1293014005 : ℚ) / 1152921504606846976⟩, ⟨(-539767047 : ℚ) / 1152921504606846976, (269883523 : ℚ) / 576460752303423488⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state44, box44⟩

end ABCFlow.Leg4Tangent.Q3
