FROM registry.cloud.college.ucsb.edu/ucsb/scipy-base:latest

MAINTAINER LSIT Systems <lsitops@lsit.ucsb.edu>

USER root

RUN pip install deepface tensorflow-cpu

RUN mamba install -y gensim nltk networkx plotly pymupdf dlib spacy &&\
    mamba clean -afy &&\
    /usr/local/bin/fix-permissions "${CONDA_DIR}" || true

USER $NB_USER
