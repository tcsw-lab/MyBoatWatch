import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;
import Toybox.System;
using Toybox.Time;
using Toybox.Time.Gregorian;


var tideData as Array<Dictionary> = [
    // Format: date DDMMYYYY, times HHMM, heights in meters. Missing events are null.
    { :date => "02052026", :HHmatin => "638", :HHmatinHeight => "4.08", :HCmatin => "82", :HHsoir => "1853", :HHsoirHeight => "4.13", :HCsoir => "82", :BHmatin => "30", :BHmatinHeight => "0.65", :BHsoir => "1245", :BHsoirHeight => "0.71" },
    { :date => "03052026", :HHmatin => "711", :HHmatinHeight => "4.03", :HCmatin => "80", :HHsoir => "1926", :HHsoirHeight => "4.09", :HCsoir => "78", :BHmatin => "101", :BHmatinHeight => "0.67", :BHsoir => "1313", :BHsoirHeight => "0.76" },
    { :date => "04052026", :HHmatin => "743", :HHmatinHeight => "3.92", :HCmatin => "76", :HHsoir => "1958", :HHsoirHeight => "3.99", :HCsoir => "73", :BHmatin => "131", :BHmatinHeight => "0.71", :BHsoir => "1342", :BHsoirHeight => "0.84" },
    { :date => "05052026", :HHmatin => "814", :HHmatinHeight => "3.76", :HCmatin => "69", :HHsoir => "2029", :HHsoirHeight => "3.84", :HCsoir => "66", :BHmatin => "200", :BHmatinHeight => "0.79", :BHsoir => "1411", :BHsoirHeight => "0.96" },
    { :date => "06052026", :HHmatin => "846", :HHmatinHeight => "3.58", :HCmatin => "62", :HHsoir => "2104", :HHsoirHeight => "3.68", :HCsoir => "57", :BHmatin => "233", :BHmatinHeight => "0.91", :BHsoir => "1441", :BHsoirHeight => "1.11" },
    { :date => "07052026", :HHmatin => "922", :HHmatinHeight => "3.39", :HCmatin => "53", :HHsoir => "2146", :HHsoirHeight => "3.50", :HCsoir => "48", :BHmatin => "305", :BHmatinHeight => "1.05", :BHsoir => "1514", :BHsoirHeight => "1.27" },
    { :date => "08052026", :HHmatin => "1010", :HHmatinHeight => "3.21", :HCmatin => "44", :HHsoir => "2240", :HHsoirHeight => "3.35", :HCsoir => "40", :BHmatin => "343", :BHmatinHeight => "1.21", :BHsoir => "1556", :BHsoirHeight => "1.44" },
    { :date => "09052026", :HHmatin => "1114", :HHmatinHeight => "3.10", :HCmatin => "37", :HHsoir => "2347", :HHsoirHeight => "3.28", :HCsoir => "35", :BHmatin => "432", :BHmatinHeight => "1.37", :BHsoir => "1655", :BHsoirHeight => "1.59" },
    { :date => "10052026", :HHmatin => null, :HHmatinHeight => null, :HCmatin => null, :HHsoir => "1229", :HHsoirHeight => "3.10", :HCsoir => "35", :BHmatin => "544", :BHmatinHeight => "1.45", :BHsoir => "1822", :BHsoirHeight => "1.60" },
    { :date => "11052026", :HHmatin => "100", :HHmatinHeight => "3.33", :HCmatin => "36", :HHsoir => "1344", :HHsoirHeight => "3.24", :HCsoir => "40", :BHmatin => "708", :BHmatinHeight => "1.37", :BHsoir => "1939", :BHsoirHeight => "1.42" },
    { :date => "12052026", :HHmatin => "209", :HHmatinHeight => "3.50", :HCmatin => "45", :HHsoir => "1448", :HHsoirHeight => "3.48", :HCsoir => "51", :BHmatin => "814", :BHmatinHeight => "1.17", :BHsoir => "2042", :BHsoirHeight => "1.19" },
    { :date => "13052026", :HHmatin => "311", :HHmatinHeight => "3.72", :HCmatin => "57", :HHsoir => "1543", :HHsoirHeight => "3.74", :HCsoir => "64", :BHmatin => "914", :BHmatinHeight => "0.96", :BHsoir => "2141", :BHsoirHeight => "0.95" },
    { :date => "14052026", :HHmatin => "405", :HHmatinHeight => "3.96", :HCmatin => "70", :HHsoir => "1632", :HHsoirHeight => "3.98", :HCsoir => "77", :BHmatin => "1010", :BHmatinHeight => "0.76", :BHsoir => "2237", :BHsoirHeight => "0.72" },
    { :date => "15052026", :HHmatin => "455", :HHmatinHeight => "4.17", :HCmatin => "83", :HHsoir => "1710", :HHsoirHeight => "4.18", :HCsoir => "88", :BHmatin => "1104", :BHmatinHeight => "0.59", :BHsoir => "2330", :BHsoirHeight => "0.52" },
    { :date => "16052026", :HHmatin => "542", :HHmatinHeight => "4.32", :HCmatin => "92", :HHsoir => "1803", :HHsoirHeight => "4.33", :HCsoir => "96", :BHmatin => "1154", :BHmatinHeight => "0.48", :BHsoir => null, :BHsoirHeight => null },
    { :date => "17052026", :HHmatin => "628", :HHmatinHeight => "4.40", :HCmatin => "98", :HHsoir => "1848", :HHsoirHeight => "4.42", :HCsoir => "99", :BHmatin => "19", :BHmatinHeight => "0.37", :BHsoir => "1241", :BHsoirHeight => "0.42" },
    { :date => "18052026", :HHmatin => "715", :HHmatinHeight => "4.38", :HCmatin => "99", :HHsoir => "1934", :HHsoirHeight => "4.42", :HCsoir => "97", :BHmatin => "106", :BHmatinHeight => "0.28", :BHsoir => "1325", :BHsoirHeight => "0.44" },
    { :date => "19052026", :HHmatin => "802", :HHmatinHeight => "4.28", :HCmatin => "95", :HHsoir => "2022", :HHsoirHeight => "4.33", :HCsoir => "91", :BHmatin => "151", :BHmatinHeight => "0.29", :BHsoir => "1408", :BHsoirHeight => "0.53" },
    { :date => "20052026", :HHmatin => "853", :HHmatinHeight => "4.08", :HCmatin => "87", :HHsoir => "2114", :HHsoirHeight => "4.17", :HCsoir => "81", :BHmatin => "237", :BHmatinHeight => "0.38", :BHsoir => "1453", :BHsoirHeight => "0.68" },
    { :date => "21052026", :HHmatin => "947", :HHmatinHeight => "3.83", :HCmatin => "76", :HHsoir => "2212", :HHsoirHeight => "3.96", :HCsoir => "70", :BHmatin => "324", :BHmatinHeight => "0.54", :BHsoir => "1541", :BHsoirHeight => "0.86" },
    { :date => "22052026", :HHmatin => "1050", :HHmatinHeight => "3.59", :HCmatin => "64", :HHsoir => "2318", :HHsoirHeight => "3.77", :HCsoir => "59", :BHmatin => "416", :BHmatinHeight => "0.75", :BHsoir => "1634", :BHsoirHeight => "1.05" },
    { :date => "23052026", :HHmatin => "1159", :HHmatinHeight => "3.43", :HCmatin => "55", :HHsoir => null, :HHsoirHeight => null, :HCsoir => null, :BHmatin => "514", :BHmatinHeight => "0.94", :BHsoir => "1736", :BHsoirHeight => "1.19" },
    { :date => "24052026", :HHmatin => "26", :HHmatinHeight => "3.64", :HCmatin => "52", :HHsoir => "1307", :HHsoirHeight => "3.38", :HCsoir => "51", :BHmatin => "620", :BHmatinHeight => "1.07", :BHsoir => "1846", :BHsoirHeight => "1.23" },
    { :date => "25052026", :HHmatin => "133", :HHmatinHeight => "3.58", :HCmatin => "50", :HHsoir => "1411", :HHsoirHeight => "3.42", :HCsoir => "51", :BHmatin => "729", :BHmatinHeight => "1.10", :BHsoir => "1954", :BHsoirHeight => "1.18" },
    { :date => "26052026", :HHmatin => "236", :HHmatinHeight => "3.59", :HCmatin => "53", :HHsoir => "1510", :HHsoirHeight => "3.53", :HCsoir => "55", :BHmatin => "833", :BHmatinHeight => "1.06", :BHsoir => "2058", :BHsoirHeight => "1.08" },
    { :date => "27052026", :HHmatin => "333", :HHmatinHeight => "3.64", :HCmatin => "57", :HHsoir => "1559", :HHsoirHeight => "3.65", :HCsoir => "60", :BHmatin => "931", :BHmatinHeight => "0.98", :BHsoir => "2153", :BHsoirHeight => "0.98" },
    { :date => "28052026", :HHmatin => "421", :HHmatinHeight => "3.71", :HCmatin => "62", :HHsoir => "1641", :HHsoirHeight => "3.76", :HCsoir => "65", :BHmatin => "1020", :BHmatinHeight => "0.92", :BHsoir => "2241", :BHsoirHeight => "0.90" },
    { :date => "29052026", :HHmatin => "501", :HHmatinHeight => "3.76", :HCmatin => "67", :HHsoir => "1718", :HHsoirHeight => "3.87", :HCsoir => "68", :BHmatin => "1103", :BHmatinHeight => "0.88", :BHsoir => "2323", :BHsoirHeight => "0.85" },
    { :date => "30052026", :HHmatin => "539", :HHmatinHeight => "3.81", :HCmatin => "70", :HHsoir => "1754", :HHsoirHeight => "3.95", :HCsoir => "70", :BHmatin => "1141", :BHmatinHeight => "0.86", :BHsoir => null, :BHsoirHeight => null },
    { :date => "31052026", :HHmatin => "615", :HHmatinHeight => "3.84", :HCmatin => "71", :HHsoir => "1830", :HHsoirHeight => "3.99", :HCsoir => "71", :BHmatin => "0", :BHmatinHeight => "0.82", :BHsoir => "1206", :BHsoirHeight => "0.86" },
    { :date => "01062026", :HHmatin => "651", :HHmatinHeight => "3.83", :HCmatin => "71", :HHsoir => "1906", :HHsoirHeight => "3.99", :HCsoir => "71", :BHmatin => "35", :BHmatinHeight => "0.80", :BHsoir => "1248", :BHsoirHeight => "0.86" },
    { :date => "02062026", :HHmatin => "726", :HHmatinHeight => "3.78", :HCmatin => "70", :HHsoir => "1941", :HHsoirHeight => "3.94", :HCsoir => "69", :BHmatin => "110", :BHmatinHeight => "0.79", :BHsoir => "1322", :BHsoirHeight => "0.89" },
    { :date => "03062026", :HHmatin => "800", :HHmatinHeight => "3.70", :HCmatin => "68", :HHsoir => "2015", :HHsoirHeight => "3.87", :HCsoir => "66", :BHmatin => "145", :BHmatinHeight => "0.80", :BHsoir => "1357", :BHsoirHeight => "0.94" },
    { :date => "04062026", :HHmatin => "833", :HHmatinHeight => "3.61", :HCmatin => "64", :HHsoir => "2052", :HHsoirHeight => "3.78", :HCsoir => "62", :BHmatin => "221", :BHmatinHeight => "0.85", :BHsoir => "1431", :BHsoirHeight => "1.02" },
    { :date => "05062026", :HHmatin => "911", :HHmatinHeight => "3.52", :HCmatin => "59", :HHsoir => "2133", :HHsoirHeight => "3.68", :HCsoir => "57", :BHmatin => "257", :BHmatinHeight => "0.93", :BHsoir => "1508", :BHsoirHeight => "1.12" },
    { :date => "06062026", :HHmatin => "956", :HHmatinHeight => "3.42", :HCmatin => "54", :HHsoir => "2220", :HHsoirHeight => "3.59", :HCsoir => "52", :BHmatin => "336", :BHmatinHeight => "1.02", :BHsoir => "1548", :BHsoirHeight => "1.21" },
    { :date => "07062026", :HHmatin => "1047", :HHmatinHeight => "3.35", :HCmatin => "50", :HHsoir => "2314", :HHsoirHeight => "3.52", :HCsoir => "48", :BHmatin => "419", :BHmatinHeight => "1.11", :BHsoir => "1637", :BHsoirHeight => "1.29" },
    { :date => "08062026", :HHmatin => "1144", :HHmatinHeight => "3.31", :HCmatin => "47", :HHsoir => null, :HHsoirHeight => null, :HCsoir => null, :BHmatin => "511", :BHmatinHeight => "1.17", :BHsoir => "1736", :BHsoirHeight => "1.33" },
    { :date => "09062026", :HHmatin => "14", :HHmatinHeight => "3.51", :HCmatin => "47", :HHsoir => "1249", :HHsoirHeight => "3.35", :HCsoir => "47", :BHmatin => "614", :BHmatinHeight => "1.19", :BHsoir => "1845", :BHsoirHeight => "1.28" },
    { :date => "10062026", :HHmatin => "117", :HHmatinHeight => "3.55", :HCmatin => "49", :HHsoir => "1355", :HHsoirHeight => "3.47", :HCsoir => "52", :BHmatin => "721", :BHmatinHeight => "1.13", :BHsoir => "1953", :BHsoirHeight => "1.16" },
    { :date => "11062026", :HHmatin => "223", :HHmatinHeight => "3.66", :HCmatin => "55", :HHsoir => "1458", :HHsoirHeight => "3.65", :HCsoir => "60", :BHmatin => "827", :BHmatinHeight => "1.01", :BHsoir => "2058", :BHsoirHeight => "0.98" },
    { :date => "12062026", :HHmatin => "326", :HHmatinHeight => "3.81", :HCmatin => "64", :HHsoir => "1557", :HHsoirHeight => "3.85", :HCsoir => "69", :BHmatin => "930", :BHmatinHeight => "0.87", :BHsoir => "2201", :BHsoirHeight => "0.79" },
    { :date => "13062026", :HHmatin => "425", :HHmatinHeight => "3.98", :HCmatin => "74", :HHsoir => "1652", :HHsoirHeight => "4.06", :HCsoir => "79", :BHmatin => "1031", :BHmatinHeight => "0.73", :BHsoir => "2302", :BHsoirHeight => "0.61" },
    { :date => "14062026", :HHmatin => "521", :HHmatinHeight => "4.12", :HCmatin => "83", :HHsoir => "1744", :HHsoirHeight => "4.23", :HCsoir => "87", :BHmatin => "1128", :BHmatinHeight => "0.61", :BHsoir => "2359", :BHsoirHeight => "0.44" },
    { :date => "15062026", :HHmatin => "614", :HHmatinHeight => "4.22", :HCmatin => "90", :HHsoir => "1836", :HHsoirHeight => "4.36", :HCsoir => "93", :BHmatin => null, :BHmatinHeight => null, :BHsoir => "1221", :BHsoirHeight => "0.53" },
    { :date => "16062026", :HHmatin => "706", :HHmatinHeight => "4.26", :HCmatin => "94", :HHsoir => "1927", :HHsoirHeight => "4.42", :HCsoir => "95", :BHmatin => "52", :BHmatinHeight => "0.33", :BHsoir => "1312", :BHsoirHeight => "0.50" },
    { :date => "17062026", :HHmatin => "757", :HHmatinHeight => "4.22", :HCmatin => "94", :HHsoir => "2018", :HHsoirHeight => "4.39", :HCsoir => "93", :BHmatin => "143", :BHmatinHeight => "0.29", :BHsoir => "1359", :BHsoirHeight => "0.52" },
    { :date => "18062026", :HHmatin => "847", :HHmatinHeight => "4.10", :HCmatin => "90", :HHsoir => "2109", :HHsoirHeight => "4.29", :HCsoir => "87", :BHmatin => "231", :BHmatinHeight => "0.33", :BHsoir => "1446", :BHsoirHeight => "0.59" },
    { :date => "19062026", :HHmatin => "938", :HHmatinHeight => "3.93", :HCmatin => "83", :HHsoir => "2201", :HHsoirHeight => "4.11", :HCsoir => "79", :BHmatin => "317", :BHmatinHeight => "0.44", :BHsoir => "1531", :BHsoirHeight => "0.69" },
    { :date => "20062026", :HHmatin => "1030", :HHmatinHeight => "3.73", :HCmatin => "74", :HHsoir => "2254", :HHsoirHeight => "3.91", :HCsoir => "69", :BHmatin => "403", :BHmatinHeight => "0.60", :BHsoir => "1617", :BHsoirHeight => "0.83" },
    { :date => "21062026", :HHmatin => "1123", :HHmatinHeight => "3.55", :HCmatin => "64", :HHsoir => "2348", :HHsoirHeight => "3.70", :HCsoir => "59", :BHmatin => "450", :BHmatinHeight => "0.80", :BHsoir => "1707", :BHsoirHeight => "0.99" },
    { :date => "22062026", :HHmatin => null, :HHmatinHeight => null, :HCmatin => null, :HHsoir => "1219", :HHsoirHeight => "3.41", :HCsoir => "55", :BHmatin => "541", :BHmatinHeight => "0.99", :BHsoir => "1801", :BHsoirHeight => "1.13" },
    { :date => "23062026", :HHmatin => "44", :HHmatinHeight => "3.53", :HCmatin => "51", :HHsoir => "1316", :HHsoirHeight => "3.34", :HCsoir => "48", :BHmatin => "637", :BHmatinHeight => "1.15", :BHsoir => "1902", :BHsoirHeight => "1.24" },
    { :date => "24062026", :HHmatin => "142", :HHmatinHeight => "3.42", :HCmatin => "47", :HHsoir => "1416", :HHsoirHeight => "3.35", :HCsoir => "46", :BHmatin => "738", :BHmatinHeight => "1.24", :BHsoir => "2007", :BHsoirHeight => "1.27" },
    { :date => "25062026", :HHmatin => "243", :HHmatinHeight => "3.38", :HCmatin => "46", :HHsoir => "1515", :HHsoirHeight => "3.43", :HCsoir => "47", :BHmatin => "842", :BHmatinHeight => "1.25", :BHsoir => "2111", :BHsoirHeight => "1.22" },
    { :date => "26062026", :HHmatin => "342", :HHmatinHeight => "3.41", :HCmatin => "49", :HHsoir => "1608", :HHsoirHeight => "3.54", :HCsoir => "51", :BHmatin => "940", :BHmatinHeight => "1.19", :BHsoir => "2208", :BHsoirHeight => "1.13" },
    { :date => "27062026", :HHmatin => "434", :HHmatinHeight => "3.48", :HCmatin => "54", :HHsoir => "1654", :HHsoirHeight => "3.67", :HCsoir => "56", :BHmatin => "1031", :BHmatinHeight => "1.10", :BHsoir => "2256", :BHsoirHeight => "1.03" },
    { :date => "28062026", :HHmatin => "519", :HHmatinHeight => "3.57", :HCmatin => "59", :HHsoir => "1735", :HHsoirHeight => "3.79", :HCsoir => "61", :BHmatin => "1115", :BHmatinHeight => "1.03", :BHsoir => "2339", :BHsoirHeight => "0.95" },
    { :date => "29062026", :HHmatin => "559", :HHmatinHeight => "3.66", :HCmatin => "63", :HHsoir => "1814", :HHsoirHeight => "3.89", :HCsoir => "65", :BHmatin => "1154", :BHmatinHeight => "0.97", :BHsoir => null, :BHsoirHeight => null },
    { :date => "30062026", :HHmatin => "637", :HHmatinHeight => "3.72", :HCmatin => "67", :HHsoir => "1851", :HHsoirHeight => "3.95", :HCsoir => "69", :BHmatin => "18", :BHmatinHeight => "0.87", :BHsoir => "1232", :BHsoirHeight => "0.91" },
    { :date => "01072026", :HHmatin => "713", :HHmatinHeight => "3.75", :HCmatin => "70", :HHsoir => "1927", :HHsoirHeight => "3.98", :HCsoir => "71", :BHmatin => "56", :BHmatinHeight => "0.80", :BHsoir => "1309", :BHsoirHeight => "0.86" },
    { :date => "02072026", :HHmatin => "747", :HHmatinHeight => "3.76", :HCmatin => "71", :HHsoir => "2002", :HHsoirHeight => "3.98", :HCsoir => "72", :BHmatin => "134", :BHmatinHeight => "0.74", :BHsoir => "1347", :BHsoirHeight => "0.84" },
    { :date => "03072026", :HHmatin => "821", :HHmatinHeight => "3.76", :HCmatin => "72", :HHsoir => "2038", :HHsoirHeight => "3.96", :HCsoir => "71", :BHmatin => "211", :BHmatinHeight => "0.73", :BHsoir => "1423", :BHsoirHeight => "0.85" },
    { :date => "04072026", :HHmatin => "855", :HHmatinHeight => "3.73", :HCmatin => "70", :HHsoir => "2115", :HHsoirHeight => "3.92", :HCsoir => "69", :BHmatin => "247", :BHmatinHeight => "0.75", :BHsoir => "1458", :BHsoirHeight => "0.89" },
    { :date => "05072026", :HHmatin => "934", :HHmatinHeight => "3.68", :HCmatin => "68", :HHsoir => "2156", :HHsoirHeight => "3.84", :HCsoir => "66", :BHmatin => "322", :BHmatinHeight => "0.80", :BHsoir => "1533", :BHsoirHeight => "0.94" },
    { :date => "06072026", :HHmatin => "1017", :HHmatinHeight => "3.60", :HCmatin => "64", :HHsoir => "2241", :HHsoirHeight => "3.75", :HCsoir => "61", :BHmatin => "359", :BHmatinHeight => "0.87", :BHsoir => "1613", :BHsoirHeight => "1.01" },
    { :date => "07072026", :HHmatin => "1104", :HHmatinHeight => "3.52", :HCmatin => "59", :HHsoir => "2332", :HHsoirHeight => "3.65", :HCsoir => "56", :BHmatin => "440", :BHmatinHeight => "0.95", :BHsoir => "1659", :BHsoirHeight => "1.09" },
    { :date => "08072026", :HHmatin => null, :HHmatinHeight => null, :HCmatin => null, :HHsoir => "1201", :HHsoirHeight => "3.45", :HCsoir => "54", :BHmatin => "530", :BHmatinHeight => "1.05", :BHsoir => "1758", :BHsoirHeight => "1.17" },
    { :date => "09072026", :HHmatin => "32", :HHmatinHeight => "3.57", :HCmatin => "52", :HHsoir => "1306", :HHsoirHeight => "3.45", :HCsoir => "52", :BHmatin => "633", :BHmatinHeight => "1.13", :BHsoir => "1910", :BHsoirHeight => "1.18" },
    { :date => "10072026", :HHmatin => "141", :HHmatinHeight => "3.55", :HCmatin => "52", :HHsoir => "1419", :HHsoirHeight => "3.54", :HCsoir => "53", :BHmatin => "746", :BHmatinHeight => "1.13", :BHsoir => "2025", :BHsoirHeight => "1.08" },
    { :date => "11072026", :HHmatin => "255", :HHmatinHeight => "3.62", :HCmatin => "56", :HHsoir => "1531", :HHsoirHeight => "3.71", :HCsoir => "60", :BHmatin => "859", :BHmatinHeight => "1.04", :BHsoir => "2136", :BHsoirHeight => "0.91" },
    { :date => "12072026", :HHmatin => "406", :HHmatinHeight => "3.76", :HCmatin => "65", :HHsoir => "1635", :HHsoirHeight => "3.94", :HCsoir => "70", :BHmatin => "1007", :BHmatinHeight => "0.91", :BHsoir => "2245", :BHsoirHeight => "0.71" },
    { :date => "13072026", :HHmatin => "509", :HHmatinHeight => "3.94", :HCmatin => "76", :HHsoir => "1733", :HHsoirHeight => "4.18", :HCsoir => "81", :BHmatin => "1112", :BHmatinHeight => "0.75", :BHsoir => "2348", :BHsoirHeight => "0.51" },
    { :date => "14072026", :HHmatin => "606", :HHmatinHeight => "4.11", :HCmatin => "86", :HHsoir => "1827", :HHsoirHeight => "4.37", :HCsoir => "90", :BHmatin => null, :BHmatinHeight => null, :BHsoir => "1211", :BHsoirHeight => "0.60" },
    { :date => "15072026", :HHmatin => "657", :HHmatinHeight => "4.22", :HCmatin => "94", :HHsoir => "1918", :HHsoirHeight => "4.48", :HCsoir => "96", :BHmatin => "45", :BHmatinHeight => "0.34", :BHsoir => "1304", :BHsoirHeight => "0.48" },
    { :date => "16072026", :HHmatin => "746", :HHmatinHeight => "4.25", :HCmatin => "98", :HHsoir => "2006", :HHsoirHeight => "4.49", :HCsoir => "98", :BHmatin => "136", :BHmatinHeight => "0.24", :BHsoir => "1352", :BHsoirHeight => "0.43" },
    { :date => "17072026", :HHmatin => "832", :HHmatinHeight => "4.18", :HCmatin => "97", :HHsoir => "2052", :HHsoirHeight => "4.40", :HCsoir => "94", :BHmatin => "222", :BHmatinHeight => "0.25", :BHsoir => "1435", :BHsoirHeight => "0.45" },
    { :date => "18072026", :HHmatin => "915", :HHmatinHeight => "4.05", :HCmatin => "91", :HHsoir => "2135", :HHsoirHeight => "4.22", :HCsoir => "86", :BHmatin => "303", :BHmatinHeight => "0.36", :BHsoir => "1514", :BHsoirHeight => "0.54" },
    { :date => "19072026", :HHmatin => "956", :HHmatinHeight => "3.85", :HCmatin => "81", :HHsoir => "2216", :HHsoirHeight => "3.97", :HCsoir => "75", :BHmatin => "341", :BHmatinHeight => "0.54", :BHsoir => "1552", :BHsoirHeight => "0.69" },
    { :date => "20072026", :HHmatin => "1036", :HHmatinHeight => "3.65", :HCmatin => "69", :HHsoir => "2258", :HHsoirHeight => "3.71", :HCsoir => "63", :BHmatin => "418", :BHmatinHeight => "0.76", :BHsoir => "1632", :BHsoirHeight => "0.89" },
    { :date => "21072026", :HHmatin => "1120", :HHmatinHeight => "3.45", :HCmatin => "57", :HHsoir => "2347", :HHsoirHeight => "3.45", :HCsoir => "50", :BHmatin => "458", :BHmatinHeight => "1.00", :BHsoir => "1715", :BHsoirHeight => "1.12" },
    { :date => "22072026", :HHmatin => null, :HHmatinHeight => null, :HCmatin => null, :HHsoir => "1215", :HHsoirHeight => "3.29", :HCsoir => "45", :BHmatin => "543", :BHmatinHeight => "1.24", :BHsoir => "1808", :BHsoirHeight => "1.35" },
    { :date => "23072026", :HHmatin => "46", :HHmatinHeight => "3.25", :HCmatin => "40", :HHsoir => "1320", :HHsoirHeight => "3.20", :HCsoir => "37", :BHmatin => "641", :BHmatinHeight => "1.44", :BHsoir => "1917", :BHsoirHeight => "1.49" },
    { :date => "24072026", :HHmatin => "153", :HHmatinHeight => "3.13", :HCmatin => "35", :HHsoir => "1431", :HHsoirHeight => "3.22", :HCsoir => "35", :BHmatin => "754", :BHmatinHeight => "1.52", :BHsoir => "2035", :BHsoirHeight => "1.47" },
    { :date => "25072026", :HHmatin => "309", :HHmatinHeight => "3.15", :HCmatin => "37", :HHsoir => "1541", :HHsoirHeight => "3.35", :HCsoir => "40", :BHmatin => "908", :BHmatinHeight => "1.45", :BHsoir => "2143", :BHsoirHeight => "1.33" },
    { :date => "26072026", :HHmatin => "416", :HHmatinHeight => "3.27", :HCmatin => "44", :HHsoir => "1636", :HHsoirHeight => "3.54", :HCsoir => "48", :BHmatin => "1007", :BHmatinHeight => "1.30", :BHsoir => "2236", :BHsoirHeight => "1.15" },
    { :date => "27072026", :HHmatin => "504", :HHmatinHeight => "3.44", :HCmatin => "53", :HHsoir => "1719", :HHsoirHeight => "3.72", :HCsoir => "57", :BHmatin => "1056", :BHmatinHeight => "1.14", :BHsoir => "2322", :BHsoirHeight => "0.99" },
    { :date => "28072026", :HHmatin => "544", :HHmatinHeight => "3.60", :HCmatin => "61", :HHsoir => "1758", :HHsoirHeight => "3.89", :HCsoir => "65", :BHmatin => "1138", :BHmatinHeight => "0.99", :BHsoir => null, :BHsoirHeight => null },
    { :date => "29072026", :HHmatin => "621", :HHmatinHeight => "3.74", :HCmatin => "69", :HHsoir => "1834", :HHsoirHeight => "4.02", :HCsoir => "72", :BHmatin => "3", :BHmatinHeight => "0.84", :BHsoir => "1218", :BHsoirHeight => "0.87" },
    { :date => "30072026", :HHmatin => "655", :HHmatinHeight => "3.85", :HCmatin => "75", :HHsoir => "1909", :HHsoirHeight => "4.12", :HCsoir => "78", :BHmatin => "42", :BHmatinHeight => "0.72", :BHsoir => "1256", :BHsoirHeight => "0.76" },
    { :date => "31072026", :HHmatin => "729", :HHmatinHeight => "3.93", :HCmatin => "80", :HHsoir => "1943", :HHsoirHeight => "4.18", :HCsoir => "82", :BHmatin => "119", :BHmatinHeight => "0.63", :BHsoir => "1333", :BHsoirHeight => "0.69" },
    { :date => "01082026", :HHmatin => "801", :HHmatinHeight => "3.97", :HCmatin => "83", :HHsoir => "2016", :HHsoirHeight => "4.19", :HCsoir => "83", :BHmatin => "156", :BHmatinHeight => "0.58", :BHsoir => "1408", :BHsoirHeight => "0.66" },
    { :date => "02082026", :HHmatin => "833", :HHmatinHeight => "3.98", :HCmatin => "83", :HHsoir => "2051", :HHsoirHeight => "4.16", :HCsoir => "82", :BHmatin => "230", :BHmatinHeight => "0.59", :BHsoir => "1440", :BHsoirHeight => "0.69" },
    { :date => "03082026", :HHmatin => "908", :HHmatinHeight => "3.93", :HCmatin => "80", :HHsoir => "2128", :HHsoirHeight => "4.06", :HCsoir => "77", :BHmatin => "302", :BHmatinHeight => "0.64", :BHsoir => "1512", :BHsoirHeight => "0.74" },
    { :date => "04082026", :HHmatin => "946", :HHmatinHeight => "3.83", :HCmatin => "74", :HHsoir => "2209", :HHsoirHeight => "3.91", :HCsoir => "70", :BHmatin => "334", :BHmatinHeight => "0.73", :BHsoir => "1547", :BHsoirHeight => "0.83" },
    { :date => "05082026", :HHmatin => "1028", :HHmatinHeight => "3.69", :HCmatin => "66", :HHsoir => "2256", :HHsoirHeight => "3.72", :HCsoir => "61", :BHmatin => "410", :BHmatinHeight => "0.84", :BHsoir => "1629", :BHsoirHeight => "0.96" },
    { :date => "06082026", :HHmatin => "1120", :HHmatinHeight => "3.53", :HCmatin => "57", :HHsoir => "2356", :HHsoirHeight => "3.52", :HCsoir => "52", :BHmatin => "455", :BHmatinHeight => "1.01", :BHsoir => "1722", :BHsoirHeight => "1.13" },
    { :date => "07082026", :HHmatin => null, :HHmatinHeight => null, :HCmatin => null, :HHsoir => "1229", :HHsoirHeight => "3.42", :HCsoir => "48", :BHmatin => "553", :BHmatinHeight => "1.21", :BHsoir => "1837", :BHsoirHeight => "1.27" },
    { :date => "08082026", :HHmatin => "113", :HHmatinHeight => "3.40", :HCmatin => "46", :HHsoir => "1354", :HHsoirHeight => "3.44", :HCsoir => "46", :BHmatin => "715", :BHmatinHeight => "1.32", :BHsoir => "2006", :BHsoirHeight => "1.22" },
    { :date => "09082026", :HHmatin => "242", :HHmatinHeight => "3.44", :HCmatin => "48", :HHsoir => "1520", :HHsoirHeight => "3.63", :HCsoir => "53", :BHmatin => "840", :BHmatinHeight => "1.25", :BHsoir => "2127", :BHsoirHeight => "1.02" },
    { :date => "10082026", :HHmatin => "401", :HHmatinHeight => "3.63", :HCmatin => "59", :HHsoir => "1629", :HHsoirHeight => "3.92", :HCsoir => "66", :BHmatin => "957", :BHmatinHeight => "1.05", :BHsoir => "2240", :BHsoirHeight => "0.75" },
    { :date => "11082026", :HHmatin => "504", :HHmatinHeight => "3.89", :HCmatin => "74", :HHsoir => "1727", :HHsoirHeight => "4.21", :HCsoir => "81", :BHmatin => "1106", :BHmatinHeight => "0.80", :BHsoir => "2343", :BHsoirHeight => "0.48" },
    { :date => "12082026", :HHmatin => "557", :HHmatinHeight => "4.11", :HCmatin => "87", :HHsoir => "1817", :HHsoirHeight => "4.44", :HCsoir => "93", :BHmatin => null, :BHmatinHeight => null, :BHsoir => "1203", :BHsoirHeight => "0.56" },
    { :date => "13082026", :HHmatin => "644", :HHmatinHeight => "4.26", :HCmatin => "97", :HHsoir => "1903", :HHsoirHeight => "4.56", :HCsoir => "100", :BHmatin => "36", :BHmatinHeight => "0.28", :BHsoir => "1253", :BHsoirHeight => "0.40" },
    { :date => "14082026", :HHmatin => "728", :HHmatinHeight => "4.31", :HCmatin => "102", :HHsoir => "1946", :HHsoirHeight => "4.56", :HCsoir => "102", :BHmatin => "123", :BHmatinHeight => "0.20", :BHsoir => "1337", :BHsoirHeight => "0.34" },
    { :date => "15082026", :HHmatin => "807", :HHmatinHeight => "4.27", :HCmatin => "101", :HHsoir => "2025", :HHsoirHeight => "4.45", :HCsoir => "98", :BHmatin => "203", :BHmatinHeight => "0.25", :BHsoir => "1415", :BHsoirHeight => "0.38" },
    { :date => "16082026", :HHmatin => "843", :HHmatinHeight => "4.14", :HCmatin => "95", :HHsoir => "2100", :HHsoirHeight => "4.26", :HCsoir => "90", :BHmatin => "239", :BHmatinHeight => "0.39", :BHsoir => "1449", :BHsoirHeight => "0.51" },
    { :date => "17082026", :HHmatin => "916", :HHmatinHeight => "3.97", :HCmatin => "84", :HHsoir => "2132", :HHsoirHeight => "4.00", :HCsoir => "78", :BHmatin => "311", :BHmatinHeight => "0.59", :BHsoir => "1521", :BHsoirHeight => "0.68" },
    { :date => "18082026", :HHmatin => "947", :HHmatinHeight => "3.77", :HCmatin => "71", :HHsoir => "2206", :HHsoirHeight => "3.71", :HCsoir => "64", :BHmatin => "341", :BHmatinHeight => "0.82", :BHsoir => "1553", :BHsoirHeight => "0.91" },
    { :date => "19082026", :HHmatin => "1024", :HHmatinHeight => "3.54", :HCmatin => "57", :HHsoir => "2246", :HHsoirHeight => "3.41", :HCsoir => "49", :BHmatin => "412", :BHmatinHeight => "1.07", :BHsoir => "1628", :BHsoirHeight => "1.18" },
    { :date => "20082026", :HHmatin => "1113", :HHmatinHeight => "3.30", :HCmatin => "42", :HHsoir => "2347", :HHsoirHeight => "3.12", :HCsoir => "36", :BHmatin => "447", :BHmatinHeight => "1.34", :BHsoir => "1709", :BHsoirHeight => "1.46" },
    { :date => "21082026", :HHmatin => null, :HHmatinHeight => null, :HCmatin => null, :HHsoir => "1225", :HHsoirHeight => "3.12", :HCsoir => "30", :BHmatin => "533", :BHmatinHeight => "1.61", :BHsoir => "1816", :BHsoirHeight => "1.70" },
    { :date => "22082026", :HHmatin => "107", :HHmatinHeight => "2.95", :HCmatin => "27", :HHsoir => "1349", :HHsoirHeight => "3.08", :HCsoir => "26", :BHmatin => "703", :BHmatinHeight => "1.78", :BHsoir => "2009", :BHsoirHeight => "1.69" },
    { :date => "23082026", :HHmatin => "240", :HHmatinHeight => "2.97", :HCmatin => "28", :HHsoir => "1515", :HHsoirHeight => "3.23", :HCsoir => "32", :BHmatin => "843", :BHmatinHeight => "1.67", :BHsoir => "2122", :BHsoirHeight => "1.47" },
    { :date => "24082026", :HHmatin => "356", :HHmatinHeight => "3.17", :HCmatin => "38", :HHsoir => "1613", :HHsoirHeight => "3.48", :HCsoir => "44", :BHmatin => "945", :BHmatinHeight => "1.44", :BHsoir => "2214", :BHsoirHeight => "1.22" },
    { :date => "25082026", :HHmatin => "443", :HHmatinHeight => "3.41", :HCmatin => "51", :HHsoir => "1656", :HHsoirHeight => "3.74", :HCsoir => "57", :BHmatin => "1033", :BHmatinHeight => "1.19", :BHsoir => "2259", :BHsoirHeight => "0.98" },
    { :date => "26082026", :HHmatin => "521", :HHmatinHeight => "3.65", :HCmatin => "63", :HHsoir => "1734", :HHsoirHeight => "3.97", :HCsoir => "68", :BHmatin => "1116", :BHmatinHeight => "0.98", :BHsoir => "2340", :BHsoirHeight => "0.79" },
    { :date => "27082026", :HHmatin => "556", :HHmatinHeight => "3.85", :HCmatin => "74", :HHsoir => "1810", :HHsoirHeight => "4.16", :HCsoir => "78", :BHmatin => "1156", :BHmatinHeight => "0.80", :BHsoir => null, :BHsoirHeight => null },
    { :date => "28082026", :HHmatin => "630", :HHmatinHeight => "4.02", :HCmatin => "83", :HHsoir => "1844", :HHsoirHeight => "4.30", :HCsoir => "86", :BHmatin => "20", :BHmatinHeight => "0.64", :BHsoir => "1235", :BHsoirHeight => "0.66" },
    { :date => "29082026", :HHmatin => "703", :HHmatinHeight => "4.13", :HCmatin => "89", :HHsoir => "1918", :HHsoirHeight => "4.38", :HCsoir => "91", :BHmatin => "58", :BHmatinHeight => "0.54", :BHsoir => "1312", :BHsoirHeight => "0.57" },
    { :date => "30082026", :HHmatin => "735", :HHmatinHeight => "4.20", :HCmatin => "93", :HHsoir => "1950", :HHsoirHeight => "4.40", :HCsoir => "93", :BHmatin => "134", :BHmatinHeight => "0.49", :BHsoir => "1347", :BHsoirHeight => "0.54" },
    { :date => "31082026", :HHmatin => "806", :HHmatinHeight => "4.20", :HCmatin => "93", :HHsoir => "2024", :HHsoirHeight => "4.35", :HCsoir => "91", :BHmatin => "207", :BHmatinHeight => "0.51", :BHsoir => "1419", :BHsoirHeight => "0.57" },
    { :date => "01092026", :HHmatin => "841", :HHmatinHeight => "4.15", :HCmatin => "89", :HHsoir => "2101", :HHsoirHeight => "4.22", :HCsoir => "85", :BHmatin => "238", :BHmatinHeight => "0.58", :BHsoir => "1451", :BHsoirHeight => "0.64" },
    { :date => "02092026", :HHmatin => "918", :HHmatinHeight => "4.02", :HCmatin => "81", :HHsoir => "2142", :HHsoirHeight => "4.00", :HCsoir => "75", :BHmatin => "310", :BHmatinHeight => "0.69", :BHsoir => "1526", :BHsoirHeight => "0.76" },
    { :date => "03092026", :HHmatin => "1001", :HHmatinHeight => "3.82", :HCmatin => "69", :HHsoir => "2230", :HHsoirHeight => "3.71", :HCsoir => "62", :BHmatin => "346", :BHmatinHeight => "0.85", :BHsoir => "1607", :BHsoirHeight => "0.94" },
    { :date => "04092026", :HHmatin => "1053", :HHmatinHeight => "3.60", :HCmatin => "55", :HHsoir => "2334", :HHsoirHeight => "3.43", :HCsoir => "48", :BHmatin => "430", :BHmatinHeight => "1.09", :BHsoir => "1701", :BHsoirHeight => "1.19" },
    { :date => "05092026", :HHmatin => null, :HHmatinHeight => null, :HCmatin => null, :HHsoir => "1207", :HHsoirHeight => "3.41", :HCsoir => "43", :BHmatin => "529", :BHmatinHeight => "1.35", :BHsoir => "1821", :BHsoirHeight => "1.38" },
    { :date => "06092026", :HHmatin => "105", :HHmatinHeight => "3.28", :HCmatin => "40", :HHsoir => "1350", :HHsoirHeight => "3.43", :HCsoir => "41", :BHmatin => "700", :BHmatinHeight => "1.50", :BHsoir => "2003", :BHsoirHeight => "1.31" },
    { :date => "07092026", :HHmatin => "245", :HHmatinHeight => "3.38", :HCmatin => "45", :HHsoir => "1519", :HHsoirHeight => "3.68", :HCsoir => "52", :BHmatin => "836", :BHmatinHeight => "1.36", :BHsoir => "2127", :BHsoirHeight => "1.03" },
    { :date => "08092026", :HHmatin => "359", :HHmatinHeight => "3.66", :HCmatin => "60", :HHsoir => "1624", :HHsoirHeight => "4.01", :HCsoir => "68", :BHmatin => "953", :BHmatinHeight => "1.07", :BHsoir => "2234", :BHsoirHeight => "0.70" },
    { :date => "09092026", :HHmatin => "455", :HHmatinHeight => "3.95", :HCmatin => "76", :HHsoir => "1715", :HHsoirHeight => "4.29", :HCsoir => "83", :BHmatin => "1055", :BHmatinHeight => "0.76", :BHsoir => "2329", :BHsoirHeight => "0.44" },
    { :date => "10092026", :HHmatin => "542", :HHmatinHeight => "4.17", :HCmatin => "90", :HHsoir => "1800", :HHsoirHeight => "4.48", :HCsoir => "95", :BHmatin => "1148", :BHmatinHeight => "0.51", :BHsoir => null, :BHsoirHeight => null },
    { :date => "11092026", :HHmatin => "623", :HHmatinHeight => "4.30", :HCmatin => "98", :HHsoir => "1841", :HHsoirHeight => "4.56", :HCsoir => "101", :BHmatin => "17", :BHmatinHeight => "0.29", :BHsoir => "1233", :BHsoirHeight => "0.38" },
    { :date => "12092026", :HHmatin => "702", :HHmatinHeight => "4.35", :HCmatin => "102", :HHsoir => "1918", :HHsoirHeight => "4.54", :HCsoir => "101", :BHmatin => "59", :BHmatinHeight => "0.28", :BHsoir => "1313", :BHsoirHeight => "0.37" },
    { :date => "13092026", :HHmatin => "736", :HHmatinHeight => "4.32", :HCmatin => "100", :HHsoir => "1952", :HHsoirHeight => "4.43", :HCsoir => "97", :BHmatin => "136", :BHmatinHeight => "0.37", :BHsoir => "1348", :BHsoirHeight => "0.45" },
    { :date => "14092026", :HHmatin => "808", :HHmatinHeight => "4.22", :HCmatin => "93", :HHsoir => "2023", :HHsoirHeight => "4.24", :HCsoir => "89", :BHmatin => "207", :BHmatinHeight => "0.53", :BHsoir => "1418", :BHsoirHeight => "0.58" },
    { :date => "15092026", :HHmatin => "838", :HHmatinHeight => "4.08", :HCmatin => "83", :HHsoir => "2053", :HHsoirHeight => "4.00", :HCsoir => "77", :BHmatin => "235", :BHmatinHeight => "0.71", :BHsoir => "1446", :BHsoirHeight => "0.75" },
    { :date => "16092026", :HHmatin => "908", :HHmatinHeight => "3.89", :HCmatin => "70", :HHsoir => "2123", :HHsoirHeight => "3.72", :HCsoir => "63", :BHmatin => "301", :BHmatinHeight => "0.91", :BHsoir => "1514", :BHsoirHeight => "0.97" },
    { :date => "17092026", :HHmatin => "941", :HHmatinHeight => "3.65", :HCmatin => "56", :HHsoir => "2200", :HHsoirHeight => "3.40", :HCsoir => "49", :BHmatin => "328", :BHmatinHeight => "1.14", :BHsoir => "1544", :BHsoirHeight => "1.22" },
    { :date => "18092026", :HHmatin => "1024", :HHmatinHeight => "3.38", :HCmatin => "41", :HHsoir => "2249", :HHsoirHeight => "3.10", :HCsoir => "35", :BHmatin => "357", :BHmatinHeight => "1.40", :BHsoir => "1619", :BHsoirHeight => "1.50" },
    { :date => "19092026", :HHmatin => "1128", :HHmatinHeight => "3.14", :HCmatin => "28", :HHsoir => null, :HHsoirHeight => null, :HCsoir => null, :BHmatin => "434", :BHmatinHeight => "1.67", :BHsoir => "1710", :BHsoirHeight => "1.76" },
    { :date => "20092026", :HHmatin => "16", :HHmatinHeight => "2.89", :HCmatin => "24", :HHsoir => "1301", :HHsoirHeight => "3.05", :HCsoir => "22", :BHmatin => "539", :BHmatinHeight => "1.90", :BHsoir => "1936", :BHsoirHeight => "1.82" },
    { :date => "21092026", :HHmatin => "159", :HHmatinHeight => "2.92", :HCmatin => "24", :HHsoir => "1431", :HHsoirHeight => "3.20", :HCsoir => "29", :BHmatin => "809", :BHmatinHeight => "1.82", :BHsoir => "2048", :BHsoirHeight => "1.57" },
    { :date => "22092026", :HHmatin => "318", :HHmatinHeight => "3.15", :HCmatin => "35", :HHsoir => "1535", :HHsoirHeight => "3.47", :HCsoir => "42", :BHmatin => "909", :BHmatinHeight => "1.55", :BHsoir => "2139", :BHsoirHeight => "1.28" },
    { :date => "23092026", :HHmatin => "406", :HHmatinHeight => "3.44", :HCmatin => "50", :HHsoir => "1621", :HHsoirHeight => "3.77", :HCsoir => "57", :BHmatin => "958", :BHmatinHeight => "1.26", :BHsoir => "2224", :BHsoirHeight => "1.01" },
    { :date => "24092026", :HHmatin => "446", :HHmatinHeight => "3.73", :HCmatin => "64", :HHsoir => "1701", :HHsoirHeight => "4.04", :HCsoir => "71", :BHmatin => "1043", :BHmatinHeight => "1.00", :BHsoir => "2308", :BHsoirHeight => "0.79" },
    { :date => "25092026", :HHmatin => "523", :HHmatinHeight => "3.97", :HCmatin => "77", :HHsoir => "1739", :HHsoirHeight => "4.26", :HCsoir => "82", :BHmatin => "1126", :BHmatinHeight => "0.79", :BHsoir => "2350", :BHsoirHeight => "0.62" },
    { :date => "26092026", :HHmatin => "559", :HHmatinHeight => "4.16", :HCmatin => "87", :HHsoir => "1815", :HHsoirHeight => "4.42", :HCsoir => "92", :BHmatin => null, :BHmatinHeight => null, :BHsoir => "1207", :BHsoirHeight => "0.63" },
    { :date => "27092026", :HHmatin => "633", :HHmatinHeight => "4.29", :HCmatin => "95", :HHsoir => "1850", :HHsoirHeight => "4.50", :HCsoir => "97", :BHmatin => "30", :BHmatinHeight => "0.52", :BHsoir => "1246", :BHsoirHeight => "0.53" },
    { :date => "28092026", :HHmatin => "707", :HHmatinHeight => "4.37", :HCmatin => "99", :HHsoir => "1924", :HHsoirHeight => "4.52", :HCsoir => "99", :BHmatin => "107", :BHmatinHeight => "0.48", :BHsoir => "1323", :BHsoirHeight => "0.49" },
    { :date => "29092026", :HHmatin => "741", :HHmatinHeight => "4.38", :HCmatin => "98", :HHsoir => "2001", :HHsoirHeight => "4.44", :HCsoir => "96", :BHmatin => "142", :BHmatinHeight => "0.50", :BHsoir => "1358", :BHsoirHeight => "0.51" },
    { :date => "30092026", :HHmatin => "817", :HHmatinHeight => "4.31", :HCmatin => "92", :HHsoir => "2040", :HHsoirHeight => "4.27", :HCsoir => "88", :BHmatin => "216", :BHmatinHeight => "0.58", :BHsoir => "1433", :BHsoirHeight => "0.59" }
];

function getTideInfo(targetDate) {
    for (var i = 0; i < tideData.size(); i += 1) {
        if (tideData[i][:date] == targetDate) {
            return tideData[i];
        }
    }
    return null;
}

function getTideIndex(targetDate) {
    for (var i = 0; i < tideData.size(); i += 1) {
        if (tideData[i][:date] == targetDate) {
            return i;
        }
    }
    return -1;
}

function getTideInfoAt(index) as Dictionary? {
    if (index < 0 || index >= tideData.size()) {
        return null;
    }

    return tideData[index];
}

function getTideCount() {
    return tideData.size();
}

function pad2(value) {
    var numericValue = value.toNumber();

    if (numericValue < 10) {
        return "0" + numericValue;
    }

    return "" + numericValue;
}

function formatDateKey(dateInfo) {
    return Lang.format("$1$$2$$3$", [pad2(dateInfo.day), pad2(dateInfo.month), dateInfo.year]);
}

function formatDisplayDate(dateKey) {
    if (dateKey == null || dateKey.length() < 8) {
        return "--/--";
    }

    return dateKey.substring(0, 2) + "/" + dateKey.substring(2, 4);
}

function formatDisplayDateWithWeekday(dateKey) {
    return getWeekdayPrefix(dateKey) + " " + formatDisplayDate(dateKey);
}

function getWeekdayPrefix(dateKey) {
    if (dateKey == null || dateKey.length() < 8) {
        return "---";
    }

    var day = dateKey.substring(0, 2).toNumber();
    var month = dateKey.substring(2, 4).toNumber();
    var year = dateKey.substring(4, 8).toNumber();
    var monthOffsets = [0, 3, 2, 5, 0, 3, 5, 1, 4, 6, 2, 4];

    if (month < 3) {
        year -= 1;
    }

    var weekdayIndex = (year + (year / 4) - (year / 100) + (year / 400) + monthOffsets[month - 1] + day) % 7;
    var weekdayLabels = ["Dim", "Lun", "Mar", "Mer", "Jeu", "Ven", "Sam"];

    return weekdayLabels[weekdayIndex];
}

function formatTideTime(timeValue) {
    if (timeValue == null) {
        return "--:--";
    }

    var numericTime = timeValue.toNumber();
    var hours = numericTime / 100;
    var minutes = numericTime % 100;

    return pad2(hours) + ":" + pad2(minutes);
}

function formatTideHeight(heightValue) {
    if (heightValue == null) {
        return "--";
    }

    return heightValue + "m";
}


class MyBoatWatchApp extends Application.AppBase {

    var mSelectedTideIndex;
    var mSelectedPageOffset;
    var mCurrentDate;

    function initialize() {
        AppBase.initialize();
        mSelectedTideIndex = 0;
        mSelectedPageOffset = 0;
        mCurrentDate = null;
    }

    // onStart() is called on application start up
    function onStart(state as Dictionary?) as Void {
        mCurrentDate = null;
        mSelectedPageOffset = 0;
        refreshCurrentDateSelection(true);

        if (getTideInfoAt(mSelectedTideIndex) != null) {
            System.println("DonnÃ©es de marÃ©es chargÃ©es.");
        } else {
            System.println("Aucune donnÃ©e de marÃ©es disponible.");
        }
    }

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
    }

    // Return the initial view of your application here
    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [ new MyBoatWatchView(), new MyBoatWatchDelegate() ];
    }

    function getSelectedTideIndex() {
        refreshCurrentDateSelection(false);
        return mSelectedTideIndex;
    }

    function getSelectedDayOffset() {
        if (mSelectedPageOffset <= 1) {
            return 0;
        }

        return mSelectedPageOffset - 1;
    }

    function isTodayGraphPage() {
        refreshCurrentDateSelection(false);
        return mSelectedPageOffset == 0;
    }

    function changeSelectedTideIndex(delta) {
        refreshCurrentDateSelection(false);
        var firstIndex = getFirstSelectableTideIndex();
        var maxPageOffset = getLastSelectableTideIndex() - firstIndex + 1;
        var nextPageOffset = mSelectedPageOffset + delta;

        if (nextPageOffset < 0) {
            nextPageOffset = 0;
        } else if (nextPageOffset > maxPageOffset) {
            nextPageOffset = maxPageOffset;
        }

        if (nextPageOffset != mSelectedPageOffset) {
            mSelectedPageOffset = nextPageOffset;
            mSelectedTideIndex = firstIndex + getSelectedDayOffset();
            return true;
        }

        return false;
    }

    function getFirstSelectableTideIndex() {
        var todayIndex = getTideIndex(mCurrentDate != null ? mCurrentDate : getCurrentDate());

        if (todayIndex >= 0) {
            return todayIndex;
        }

        return 0;
    }

    function getLastSelectableTideIndex() {
        var lastIndex = getFirstSelectableTideIndex() + 7;

        if (lastIndex >= getTideCount()) {
            lastIndex = getTideCount() - 1;
        }

        return lastIndex;
    }

    function refreshCurrentDateSelection(force) {
        var today = getCurrentDate();

        if (!force && today == mCurrentDate) {
            return;
        }

        mCurrentDate = today;
        var firstIndex = getTideIndex(today);

        if (firstIndex < 0) {
            firstIndex = 0;
        }

        var lastIndex = firstIndex + 7;
        if (lastIndex >= getTideCount()) {
            lastIndex = getTideCount() - 1;
        }

        var maxPageOffset = lastIndex - firstIndex + 1;
        if (mSelectedPageOffset < 0) {
            mSelectedPageOffset = 0;
        } else if (mSelectedPageOffset > maxPageOffset) {
            mSelectedPageOffset = maxPageOffset;
        }

        mSelectedTideIndex = firstIndex + getSelectedDayOffset();
    }
}

function getApp() as MyBoatWatchApp {
    return Application.getApp() as MyBoatWatchApp;
}
 
function getCurrentDate() as String {
    return formatDateKey(Gregorian.info(Time.now(), Time.FORMAT_SHORT));
}



