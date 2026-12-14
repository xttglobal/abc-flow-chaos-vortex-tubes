/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-364745182023 : ℚ) / 1152921504606846976, (182372590457 : ℚ) / 576460752303423488⟩, ⟨(-375295918771 : ℚ) / 1152921504606846976, (375295918759 : ℚ) / 1152921504606846976⟩, ⟨(-84039551541 : ℚ) / 288230376151711744, (21009887887 : ℚ) / 72057594037927936⟩], ![⟨(-1421532094183 : ℚ) / 576460752303423488, (2843064187797 : ℚ) / 1152921504606846976⟩, ⟨(-10045390369 : ℚ) / 4503599627370496, (321452491813 : ℚ) / 144115188075855872⟩, ⟨(-2204355498545 : ℚ) / 1152921504606846976, (4305381833 : ℚ) / 2251799813685248⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state112, box112⟩

end ABCFlow.Leg4Tangent.Q0
