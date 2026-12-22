import sys
from xml.etree import ElementTree

root = ElementTree.parse(sys.argv[1]).getroot()
ns = "{http://www.w3.org/2000/svg}"
if root.tag != ns + "svg" or root.find(ns + "rect") is None:
    raise SystemExit("Expected a calendar SVG")
