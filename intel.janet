# Pure-Janet JetBrains-style language intelligence for dockerfile.

(def- dockerfile-keywords ["FROM" "RUN" "CMD" "LABEL" "EXPOSE" "ENV" "ADD" "COPY" "ENTRYPOINT" "VOLUME" "USER" "WORKDIR" "ARG" "ONBUILD" "STOPSIGNAL" "HEALTHCHECK" "SHELL"])
(def- dockerfile-stdlib ["FROM" "WORKDIR" "COPY" "RUN" "ENV" "EXPOSE" "ENTRYPOINT" "CMD"])
(def- dockerfile-symbol-rules [["ARG " "variable"] ["ENV " "constant"] ["FROM " "module"]])
(def- dockerfile-import-prefixes ["FROM "])

(lang-intel/define "dockerfile"
  {:keywords dockerfile-keywords
    :completions (janet-intel/context-completions "dockerfile" dockerfile-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "dockerfile" buf path text dockerfile-symbol-rules dockerfile-import-prefixes))
    :hover (janet-intel/hover-with-ast "dockerfile")
    :inspections [(janet-intel/todo-inspection "dockerfile")
                  (janet-intel/trailing-ws-inspection "dockerfile")]
    :intentions [(janet-intel/flip-eq-intention "dockerfile")
                 (janet-intel/doc-comment-intention "dockerfile" "#")]})
