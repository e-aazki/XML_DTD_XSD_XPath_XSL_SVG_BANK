<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="3.0">
    <xsl:template match="/">
        <html>
            <head>
                <title>Releve</title>
            </head>
            <body>
                <h3>Relevé de compte : <xsl:value-of select="releve/@RIB"/></h3>
                <ul>
                    <li>Date relevé : <xsl:value-of select="releve/dateReleve"/></li>
                    <li>solde : <xsl:value-of select="releve/solde"/></li>
                </ul>
                <table border="2" width="40%">
                    <thead>
                        <tr>
                            <th>type</th>
                            <th>date</th>
                            <th>montant</th>
                            <th>description</th>
                        </tr>
                    </thead>
                    <tbody>
                        <xsl:for-each select="releve/operations/operation">
                            <tr>
                                <td>
                                    <xsl:value-of select="@type"/>
                                </td>
                                <td>
                                    <xsl:value-of select="@date"/>
                                </td>
                                <td>
                                    <xsl:value-of select="@montant"/>
                                </td>
                                <td>
                                    <xsl:value-of select="@description"/>
                                </td>
                            </tr>
                        </xsl:for-each>
                        <tr>
                            <td colspan="2">Total des opérations de débit</td>
                            <td colspan="2">
                                <xsl:value-of
                                    select="sum(releve/operations/operation[@type = 'DEBIT']/@montant)"
                                />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">Total des opérations de débit</td>
                            <td colspan="2">
                                <xsl:value-of
                                    select="sum(releve/operations/operation[@type = 'CREDIT']/@montant)"
                                />
                            </td>
                        </tr>
                    </tbody>
                </table>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
