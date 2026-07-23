CREATE TABLE public.rag_documentos (
	id UUID NOT NULL DEFAULT gen_random_uuid(),
	pergunta STRING NOT NULL,
	resposta STRING NOT NULL,
	agente STRING NULL,
	embedding_pergunta VECTOR(384) NULL,
	embedding_resposta VECTOR(384) NULL,
	criado_em TIMESTAMP NULL DEFAULT now():::TIMESTAMP,
	CONSTRAINT rag_documentos_pkey PRIMARY KEY (id ASC)
);
