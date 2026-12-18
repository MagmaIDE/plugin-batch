# Pure-Janet JetBrains-style language intelligence for batch.

(def- batch-keywords ["echo" "set" "if" "else" "for" "in" "do" "goto" "call" "exit" "setlocal" "endlocal" "rem" "not" "exist" "defined"])
(def- batch-stdlib ["echo" "setlocal" "endlocal" "shift" "pause" "title" "cd" "dir" "copy" "del"])
(def- batch-symbol-rules [[":" "function"] ["set " "variable"]])
(def- batch-import-prefixes ["call "])

(lang-intel/define "batch"
  {:keywords batch-keywords
    :completions (janet-intel/context-completions "batch" batch-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "batch" buf path text batch-symbol-rules batch-import-prefixes))
    :hover (janet-intel/hover-with-ast "batch")
    :inspections [(janet-intel/todo-inspection "batch")
                  (janet-intel/trailing-ws-inspection "batch")]
    :intentions [(janet-intel/flip-eq-intention "batch")
                 (janet-intel/doc-comment-intention "batch" "REM")]})
