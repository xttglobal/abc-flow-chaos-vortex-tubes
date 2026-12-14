/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-63274170187 : ℚ) / 576460752303423488, (126548339585 : ℚ) / 1152921504606846976⟩, ⟨(-51688189045 : ℚ) / 1152921504606846976, (6461023629 : ℚ) / 144115188075855872⟩, ⟨(-70431221981 : ℚ) / 1152921504606846976, (8803902749 : ℚ) / 144115188075855872⟩], ![⟨(-1093706518123 : ℚ) / 1152921504606846976, (546853258869 : ℚ) / 576460752303423488⟩, ⟨(-105440107281 : ℚ) / 288230376151711744, (105440107285 : ℚ) / 288230376151711744⟩, ⟨(-71716952203 : ℚ) / 144115188075855872, (35858476099 : ℚ) / 72057594037927936⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state83, box83⟩

end ABCFlow.Leg4Tangent.Q0
