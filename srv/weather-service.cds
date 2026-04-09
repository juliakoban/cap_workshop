using {wa_totorial} from '../db/schema';

service weatherService {
    entity Voivodeships as projection on wa_totorial.Voivodeships;
    entity Cities       as projection on wa_totorial.Cities;
    entity Temperatures as projection on wa_totorial.Temperatures;
    entity Sources      as projection on wa_totorial.Sources;
}
