#!/bin/bash
m4 node_graph.dot.m4 > node_graph.dot
dot -Tsvg node_graph.dot -o ../../images/node_graph/node_graph.svg
