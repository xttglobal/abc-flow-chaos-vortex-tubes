/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-52367261547 : ℚ) / 288230376151711744, (209469045309 : ℚ) / 1152921504606846976⟩, ⟨(-39822145629 : ℚ) / 576460752303423488, (39822145631 : ℚ) / 576460752303423488⟩, ⟨(-72873411001 : ℚ) / 1152921504606846976, (72873410993 : ℚ) / 1152921504606846976⟩], ![⟨(-1588123842179 : ℚ) / 1152921504606846976, (198515480233 : ℚ) / 144115188075855872⟩, ⟨(-144115445525 : ℚ) / 288230376151711744, (144115445527 : ℚ) / 288230376151711744⟩, ⟨(-131721668999 : ℚ) / 288230376151711744, (526886675981 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state84, box84⟩

end ABCFlow.Leg8Tangent.Q2
