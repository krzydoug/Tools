function Get-LidClosePowerAction {
    [cmdletbinding()]
    Param()

    $lookuptable = @{
        '0' = 'Do Nothing'
        '1' = 'Sleep'
        '2' = 'Hibernate'
        '3' = 'Shut Down'
    }

    $acvalue = ([wmi] '\root\cimv2\power:Win32_PowerSettingDataIndex.InstanceID="Microsoft:PowerSettingDataIndex\\{8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c}\\AC\\{5ca83367-6e45-459f-a27b-476b1d01c936}"').SettingIndexValue
    $dcvalue = ([wmi] '\root\cimv2\power:Win32_PowerSettingDataIndex.InstanceID="Microsoft:PowerSettingDataIndex\\{8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c}\\DC\\{5ca83367-6e45-459f-a27b-476b1d01c936}"').SettingIndexValue
    
    [PSCustomObject]@{
        ComputerName = $env:COMPUTERNAME
        OnAcPower    = $lookuptable["$acvalue"]
        OnBattery    = $lookuptable["$dcvalue"]
    }
}
