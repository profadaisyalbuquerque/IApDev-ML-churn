# ---- Estágio 1: Base da Aplicação ----
# Começamos com uma imagem oficial e leve do Python.
# Usar a tag '-slim' economiza espaço em disco.
FROM python:3.11-slim

# Definimos um diretório de trabalho dentro do contêiner.
# Todos os comandos a seguir serão executados a partir daqui.
WORKDIR /code

# ---- Estágio 2: Instalação das Dependências ----
# Copiamos apenas o arquivo de requisitos primeiro.
# O Docker é inteligente: se este arquivo não mudar, ele reutiliza o cache
# desta camada, tornando as builds futuras muito mais rápidas.
COPY ./requirements.txt /code/requirements.txt

# Instalamos as dependências listadas no requirements.txt.
# --no-cache-dir: Não armazena o cache do pip, economizando espaço na imagem.
# --upgrade pip: Boa prática para garantir que estamos usando a versão mais recente do pip.
RUN pip install --no-cache-dir --upgrade pip
RUN pip install --no-cache-dir -r /code/requirements.txt

# ---- Estágio 3: Copiando o Código da Aplicação ----
# Agora, copiamos todo o código da nossa aplicação para o diretório de trabalho.
# Isso inclui a pasta 'app' (com main.py, explainer.py, modelos, etc.).
COPY ./app /code/app

# ---- Estágio 4: Expondo a Porta e Executando a Aplicação ----
# Dizemos ao Docker que a nossa aplicação, dentro do contêiner,
# estará ouvindo na porta 80.
EXPOSE 80

# Este é o comando que será executado quando o contêiner iniciar.
# Ele inicia o servidor Uvicorn, fazendo-o ouvir em todas as interfaces de rede ('0.0.0.0')
# na porta 80, para que possamos nos conectar a ele de fora do contêiner.
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "80"]