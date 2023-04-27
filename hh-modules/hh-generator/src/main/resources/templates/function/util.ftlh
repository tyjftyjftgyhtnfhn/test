<#function getCondition javaType className AttrName>
    <#if javaType == 'String'>
        <#return 'StringUtils.isNotBlank(' + className+ '.get' + AttrName + '())'>
    <#else>
        <#return  'ObjectUtil.isNotNull(' + className+ '.get' + AttrName +'())'>
    </#if>
</#function>

<#function querWay queryType>
    <#if queryType == "EQ">
        <#return  'eq'>
    <#elseIf queryType == "NE">
        <#return  'gt'>
    <#elseIf queryType == "GT">
        <#return  'gt'>
    <#elseIf queryType == "GTE">
        <#return  'ge'>
    <#elseIf queryType == "LT">
        <#return  'lt'>
    <#elseIf queryType == "LTE">
        <#return  'le'>
    <#elseIf queryType == "LIKE">
        <#return  'contains'>
    </#if>
</#function>
