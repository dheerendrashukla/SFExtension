//using my.bookshop as my from '../db/schema';
using {ECPersonalInformation as external} from './external/ECPersonalInformation.csn';

service CatalogService {
 //   @readonly entity Books as projection on my.Books;
    @cds.persistence:{
        table,
        skip : false
    }
    @cds.autoexpose
    entity PerPersonal as projection on external.PerPersonal{
        firstName as fName,lastName as lName, key personIdExternal as id, key startDate, '' as middleName : String
    }
}
@protocol : 'rest'
service CatalogServiceRest {
entity PerPersonal as projection on CatalogService.PerPersonal;   

}