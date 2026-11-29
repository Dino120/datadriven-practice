select distinct mdl_name, accuracy from ml_models
where accuracy in (select max(accuracy) from ml_models)
or accuracy in (select min(accuracy) from ml_models)
order by accuracy desc
-- select max(accuracy), min(accuracy) from ml_models
