-- Project Name : noname
-- Date/Time    : 2026/01/04 13:44:47
-- Author       : hmaru
-- RDBMS Type   : Oracle Database
-- Application  : A5:SQL Mk-2

-- コード管理テーブル
create table "CORE_CODE" (
  "GYOUMU_ID" character varying(5) not null
  , "GYOUMU_KBN" character varying(5) not null
  , "CODE" character varying(5) not null
  , "YUKO_DATE_FROM" character varying(8) not null
  , "YUKO_DATE_TO" character varying(8) not null
  , "VALUE" character varying(254) not null
  , "GENERAL_PURPOSE_1" character varying(254)
  , "GENERAL_PURPOSE_2" character varying(254)
  , "GENERAL_PURPOSE_3" character varying(254)
  , "GENERAL_PURPOSE_4" character varying(254)
  , "GENERAL_PURPOSE_5" character varying(254)
  , "CREATE_USER" character varying(150)
  , "CREATE_AT" timestamp(6) without time zone
  , "UPDATE_USER" character varying(150)
  , "UPDATE_AT" timestamp(6) without time zone
  , "DELETE_FLG" boolean default false
) ;

create unique index "CORE_CODE_PKI"
  on "CORE_CODE"("GYOUMU_ID","GYOUMU_KBN","CODE","YUKO_DATE_FROM");

alter table "CORE_CODE"
  add constraint "CORE_CODE_PKC" primary key ("GYOUMU_ID","GYOUMU_KBN","CODE","YUKO_DATE_FROM");

-- メニュー管理テーブル
create table "CORE_MENU" (
  "MENU_ID" character varying(254) not null
  , "MENU_NAME" character varying(254) not null
  , "SYSTEM_TYPE" character varying(1) not null
  , "ORDER" integer not null
  , "URL" character varying(254) not null
  , "ICON" character varying(30) not null
  , "REQUEST_METHOD" character varying(1) not null
  , "CREATE_USER" character varying(150)
  , "CREATE_AT" timestamp(6) without time zone
  , "UPDATE_USER" character varying(150)
  , "UPDATE_AT" timestamp(6) without time zone
  , "DELETE_FLG" boolean default false
) ;

alter table "CORE_MENU" add constraint "UK_CORE_MENU_SYSTEM_ORDER"
  unique ("SYSTEM_TYPE","ORDER") ;

create unique index "CORE_MENU_PKI"
  on "CORE_MENU"("MENU_ID");

alter table "CORE_MENU"
  add constraint "CORE_MENU_PKC" primary key ("MENU_ID");

-- 操作履歴管理テーブル
create table "CORE_OPERATION_HISTORY" (
  "OPERATION_ID" bigserial not null
  , "OPERATION_TYPE" character varying(10) not null
  , "GYOUMU_NAME" character varying(150) not null
  , "DESCRIPTION" character varying(150)
  , "CREATE_USER" character varying(150)
  , "CREATE_AT" timestamp(6) without time zone
  , "UPDATE_USER" character varying(150)
  , "UPDATE_AT" timestamp(6) without time zone
  , "DELETE_FLG" boolean default false
) ;

create unique index "CORE_OPERATION_HISTORY_PKI"
  on "CORE_OPERATION_HISTORY"("OPERATION_ID");

alter table "CORE_OPERATION_HISTORY"
  add constraint "CORE_OPERATION_HISTORY_PKC" primary key ("OPERATION_ID");

-- ユーザ基本情報テーブル
create table "CORE_USER" (
  "USER_ID" character varying(254) not null
  , "SEI" character varying(150) not null
  , "MEI" character varying(150) not null
  , "PASSWORD" character varying(128) not null
  , "LAST_LOGIN" timestamp(6) without time zone
  , "JOINED_DATE" timestamp(6) without time zone not null
  , "POSITION" character varying(20)
  , "CREATE_USER" character varying(150)
  , "CREATE_AT" timestamp(6) without time zone
  , "UPDATE_USER" character varying(150)
  , "UPDATE_AT" timestamp(6) without time zone
  , "DELETE_FLG" boolean default false
) ;

create unique index "CORE_USER_PKI"
  on "CORE_USER"("USER_ID");

alter table "CORE_USER"
  add constraint "CORE_USER_PKC" primary key ("USER_ID");

comment on table "CORE_CODE" is 'コード管理テーブル';
comment on column "CORE_CODE"."GYOUMU_ID" is '業務ID';
comment on column "CORE_CODE"."GYOUMU_KBN" is '業務区分';
comment on column "CORE_CODE"."CODE" is 'コード';
comment on column "CORE_CODE"."YUKO_DATE_FROM" is '有効開始日';
comment on column "CORE_CODE"."YUKO_DATE_TO" is '有効終了日';
comment on column "CORE_CODE"."VALUE" is 'コード値';
comment on column "CORE_CODE"."GENERAL_PURPOSE_1" is '汎用項目1';
comment on column "CORE_CODE"."GENERAL_PURPOSE_2" is '汎用項目2';
comment on column "CORE_CODE"."GENERAL_PURPOSE_3" is '汎用項目3';
comment on column "CORE_CODE"."GENERAL_PURPOSE_4" is '汎用項目4';
comment on column "CORE_CODE"."GENERAL_PURPOSE_5" is '汎用項目5';
comment on column "CORE_CODE"."CREATE_USER" is '登録ユーザ';
comment on column "CORE_CODE"."CREATE_AT" is '登録日時';
comment on column "CORE_CODE"."UPDATE_USER" is '更新ユーザ';
comment on column "CORE_CODE"."UPDATE_AT" is '更新日時';
comment on column "CORE_CODE"."DELETE_FLG" is '削除フラグ';

comment on table "CORE_MENU" is 'メニュー管理テーブル';
comment on column "CORE_MENU"."MENU_ID" is 'メニューID';
comment on column "CORE_MENU"."MENU_NAME" is 'メニュー名';
comment on column "CORE_MENU"."SYSTEM_TYPE" is 'システム種別';
comment on column "CORE_MENU"."ORDER" is '表示順';
comment on column "CORE_MENU"."URL" is '遷移URL';
comment on column "CORE_MENU"."ICON" is 'アイコン';
comment on column "CORE_MENU"."REQUEST_METHOD" is 'リクエストメソッド';
comment on column "CORE_MENU"."CREATE_USER" is '登録ユーザ';
comment on column "CORE_MENU"."CREATE_AT" is '登録日時';
comment on column "CORE_MENU"."UPDATE_USER" is '更新ユーザ';
comment on column "CORE_MENU"."UPDATE_AT" is '更新日時';
comment on column "CORE_MENU"."DELETE_FLG" is '削除フラグ';

comment on table "CORE_OPERATION_HISTORY" is '操作履歴管理テーブル';
comment on column "CORE_OPERATION_HISTORY"."OPERATION_ID" is '操作履歴ID';
comment on column "CORE_OPERATION_HISTORY"."OPERATION_TYPE" is '操作種別';
comment on column "CORE_OPERATION_HISTORY"."GYOUMU_NAME" is '業務名';
comment on column "CORE_OPERATION_HISTORY"."DESCRIPTION" is '操作内容説明';
comment on column "CORE_OPERATION_HISTORY"."CREATE_USER" is '登録ユーザ';
comment on column "CORE_OPERATION_HISTORY"."CREATE_AT" is '登録日時';
comment on column "CORE_OPERATION_HISTORY"."UPDATE_USER" is '更新ユーザ';
comment on column "CORE_OPERATION_HISTORY"."UPDATE_AT" is '更新日時';
comment on column "CORE_OPERATION_HISTORY"."DELETE_FLG" is '削除フラグ';

comment on table "CORE_USER" is 'ユーザ基本情報テーブル';
comment on column "CORE_USER"."USER_ID" is 'ユーザID';
comment on column "CORE_USER"."SEI" is '姓';
comment on column "CORE_USER"."MEI" is '名';
comment on column "CORE_USER"."PASSWORD" is 'パスワード';
comment on column "CORE_USER"."LAST_LOGIN" is '最終ログイン日時';
comment on column "CORE_USER"."JOINED_DATE" is '登録日';
comment on column "CORE_USER"."POSITION" is '役職';
comment on column "CORE_USER"."CREATE_USER" is '登録ユーザ';
comment on column "CORE_USER"."CREATE_AT" is '登録日時';
comment on column "CORE_USER"."UPDATE_USER" is '更新ユーザ';
comment on column "CORE_USER"."UPDATE_AT" is '更新日時';
comment on column "CORE_USER"."DELETE_FLG" is '削除フラグ';

