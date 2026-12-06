-- Grounded in uruguay-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def uruguay_sovereign_aiQuotaCap : Nat := 10000
def uruguay_sovereign_aiEpochUnit : Nat := 100000
inductive UruguaySovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
