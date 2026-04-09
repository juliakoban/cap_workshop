using {
    cuid,
    managed,
    sap.common.Countries
} from '@sap/cds/common';

namespace wa_totorial;

entity Voivodeships : cuid, managed {
    country    : Association to Countries;
    name       : String(120) not null;
    capital    : String(120);
    Cities     : Composition of many Cities
                     on Cities.voivodeship = $self;
    population : Integer64;
}

entity Cities : cuid, managed {
    name         : String(120);
    postalCode   : String(12);
    population   : Integer64;
    voivodeship  : Association to Voivodeships not null;
    Temperatures : Composition of many Temperatures
                       on Temperatures.city = $self;
}

entity Temperatures : cuid, managed {
    city             : Association to Cities;
    measuredAt       : Timestamp not null;
    pressureHPa      : Integer;
    humidityPct      : Integer;
    windSpeedMps     : Decimal(6, 2);
    windDirectionDeg : Integer;
    visibility       : Integer;
    description      : String;
}

entity Sources {
    key code : String(20); // 'API', 'MANUAL'
        text : String(60);
}

entity weatherConditions {
    key code        : conditionsCode;
        criticality : Integer;
        displayText : String;
}

type source         : String enum {
    API = 'API';
    MANUAL = 'MANUAL';
}

type conditionsCode : String(1) enum {
    Good = 'G';
    Neutral = 'N';
    Bad = 'B';
}
