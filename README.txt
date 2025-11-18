Contenu du zip:
- meteo.dtd               : DTD externe
- meteo-dtd.xml           : XML lié à la DTD (valide)
- meteo.xsd               : Schéma XML (XSD)
- meteo-xsd.xml           : XML lié au schéma (valide)
- meteo-to-html.xsl       : XSLT 1.0 pour produire un document HTML
- meteo-to-svg.xsl        : XSLT 1.0 pour produire des SVG animés (histogrammes)
- README.txt              : ce fichier

Usage rapide:
- Pour valider DTD: xmllint --noout --dtdvalid meteo.dtd meteo-dtd.xml
- Pour valider XSD: xmllint --noout --schema meteo.xsd meteo-xsd.xml
- Pour générer HTML: open meteo-xsd.xml in browser after adding '<?xml-stylesheet type="text/xsl" href="meteo-to-html.xsl"?>'
- Pour SVG: add '<?xml-stylesheet type="text/xsl" href="meteo-to-svg.xsl"?>' to XML and open in browser (Firefox/Chrome)
