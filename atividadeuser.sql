
-- 1) Contas User_A, User_B, User_C, User_D e User_E


CREATE USER User_A WITH PASSWORD = 'SenhaSuperSegura123!';
CREATE USER User_B WITH PASSWORD = 'SenhaSuperSegura123!';
CREATE USER User_C WITH PASSWORD = 'SenhaSuperSegura123!';
CREATE USER User_D WITH PASSWORD = 'SenhaSuperSegura123!';
CREATE USER User_E WITH PASSWORD = 'SenhaSuperSegura123!';



-- 2) Dando acesso ao User A


-- A permissão de SELECT, INSERT, UPDATE e DELETE
-- WITH GRANT OPTION permite que o User A repasse essas permissões


GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.advisor TO User_A WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.course TO User_A WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.department TO User_A WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.instructor TO User_A WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.prereq TO User_A WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.section TO User_A WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.student TO User_A WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.takes TO User_A WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.teaches TO User_A WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.time_slot TO User_A WITH GRANT OPTION;
-- Todas menos a classroom



-- 3) Listar as permissões


SELECT  princ.name
,       princ.type_desc
,       perm.permission_name
,       perm.state_desc
,       perm.class_desc
,       object_name(perm.major_id) AS nome_da_tabela
FROM    sys.database_principals princ
LEFT JOIN sys.database_permissions perm
    ON  perm.grantee_principal_id = princ.principal_id
WHERE   princ.type_desc = 'SQL_USER' 
    AND princ.name = 'User_A' -- filtrando especificamente para mostrar apenas os dados do User A
ORDER BY princ.name;