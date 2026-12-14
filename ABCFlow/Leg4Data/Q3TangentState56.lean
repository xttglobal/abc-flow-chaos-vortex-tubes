/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-382074523 : ℚ) / 288230376151711744, (764148109 : ℚ) / 576460752303423488⟩, ⟨(-539381457 : ℚ) / 1152921504606846976, (269690721 : ℚ) / 576460752303423488⟩, ⟨(-222286517 : ℚ) / 576460752303423488, (444573035 : ℚ) / 1152921504606846976⟩], ![⟨(-6065031513 : ℚ) / 72057594037927936, (48520252719 : ℚ) / 576460752303423488⟩, ⟨(-3449562995 : ℚ) / 576460752303423488, (862390749 : ℚ) / 144115188075855872⟩, ⟨(-2612666245 : ℚ) / 576460752303423488, (653166561 : ℚ) / 144115188075855872⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state56, box56⟩

end ABCFlow.Leg4Tangent.Q3
